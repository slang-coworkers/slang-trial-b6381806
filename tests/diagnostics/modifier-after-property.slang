//DIAGNOSTIC_TEST:SIMPLE(diag=diag):

// A declaration-only modifier written after `property` is parsed as part of
// the property's type expression. It must be diagnosed as a misplaced
// modifier, the same way the placement before `property` already is, rather
// than triggering an internal compiler error.

interface IFoo
{
    property float3 X { get; }
}

struct TraditionalSyntax : IFoo
{
    property override float3 X { get { return float3(1, 2, 3); } }
//diag:      ^^^^^^^^ modifier not allowed
//diag:      ^^^^^^^^ modifier 'override' is not allowed here.
}

struct ModernSyntax : IFoo
{
    property X : override float3 { get { return float3(1, 2, 3); } }
//diag:          ^^^^^^^^ modifier not allowed
//diag:          ^^^^^^^^ modifier 'override' is not allowed here.
}

struct BeforePlacement : IFoo
{
    override property float3 X { get { return float3(1, 2, 3); } }
    /*diag:
    ^^^^^^^^ modifier not allowed
    ^^^^^^^^ modifier 'override' is not allowed here.
    */
}
