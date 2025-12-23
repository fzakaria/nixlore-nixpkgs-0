From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.agda-categories: fix hash mismatch error
Date: Tue, 23 Dec 2025 03:14:28 +0000
Message-ID: <471235.c3684917654@nixpkgs.nixlore.dev>
In-Reply-To: <471235@nixpkgs.nixlore.dev>
References: <471235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471235#issuecomment-3684917654
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #471235
- Attribute: `agdaPackages.agda-categories`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).agdaPackages.agda-categories.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/1p3bizxjg3qm9nk9pqapp43qdj4d0i5v-source.drv
building '/nix/store/1p3bizxjg3qm9nk9pqapp43qdj4d0i5v-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/agda/agda-categories/archive/v0.3.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 450852   0 450852   0     0 667798     0  --:--:-- --:--:-- --:--:--  3955k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).agdaPackages.agda-categories'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
agda-categories> Checking Categories.Category.Species.Constructions (/build/source/src/Categories/Category/Species/Constructions.agda).
agda-categories> Checking Categories.Category.Topos (/build/source/src/Categories/Category/Topos.agda).
agda-categories>  Checking Categories.Diagram.SubobjectClassifier (/build/source/src/Categories/Diagram/SubobjectClassifier.agda).
agda-categories> Checking Categories.CoYoneda (/build/source/src/Categories/CoYoneda.agda).
agda-categories> Checking Categories.Comonad.Construction.CoKleisli (/build/source/src/Categories/Comonad/Construction/CoKleisli.agda).
agda-categories>  Checking Categories.Comonad.Relative (/build/source/src/Categories/Comonad/Relative.agda).
agda-categories> Checking Categories.Comonad.Distributive (/build/source/src/Categories/Comonad/Distributive.agda).
agda-categories> Checking Categories.Comonad.Morphism (/build/source/src/Categories/Comonad/Morphism.agda).
agda-categories> Checking Categories.Diagram.Coend.Colimit (/build/source/src/Categories/Diagram/Coend/Colimit.agda).
agda-categories>  Checking Categories.Functor.Instance.Twisted (/build/source/src/Categories/Functor/Instance/Twisted.agda).
agda-categories>  Checking Categories.Diagram.Coend.Properties (/build/source/src/Categories/Diagram/Coend/Properties.agda).
agda-categories>  Checking Categories.Diagram.Cowedge.Properties (/build/source/src/Categories/Diagram/Cowedge/Properties.agda).
agda-categories>   Checking Categories.Diagram.Wedge.Properties (/build/source/src/Categories/Diagram/Wedge/Properties.agda).
agda-categories> Checking Categories.Diagram.Colimit.DualProperties (/build/source/src/Categories/Diagram/Colimit/DualProperties.agda).
agda-categories> Checking Categories.Diagram.Colimit.Lan (/build/source/src/Categories/Diagram/Colimit/Lan.agda).
agda-categories>  Checking Categories.Diagram.Limit.Ran (/build/source/src/Categories/Diagram/Limit/Ran.agda).
agda-categories>   Checking Categories.Kan (/build/source/src/Categories/Kan.agda).
agda-categories>  Checking Categories.Kan.Duality (/build/source/src/Categories/Kan/Duality.agda).
agda-categories> Checking Categories.Diagram.End.Fubini (/build/source/src/Categories/Diagram/End/Fubini.agda).
agda-categories>  Checking Categories.Diagram.End.Properties (/build/source/src/Categories/Diagram/End/Properties.agda).
agda-categories>  Checking Categories.Diagram.End.Parameterized (/build/source/src/Categories/Diagram/End/Parameterized.agda).
agda-categories>   Checking Categories.Diagram.End.Limit (/build/source/src/Categories/Diagram/End/Limit.agda).
agda-categories> Checking Categories.Diagram.End.Instance.NaturalTransformations (/build/source/src/Categories/Diagram/End/Instance/NaturalTransformations.agda).
agda-categories> Checking Categories.Diagram.End.Instances.NaturalTransformation (/build/source/src/Categories/Diagram/End/Instances/NaturalTransformation.agda).
agda-categories> Checking Categories.Diagram.Equalizer.Indexed (/build/source/src/Categories/Diagram/Equalizer/Indexed.agda).
agda-categories> Checking Categories.Diagram.Finite (/build/source/src/Categories/Diagram/Finite.agda).
agda-categories> Checking Categories.Double (/build/source/src/Categories/Double.agda).
agda-categories>  Checking Categories.Double.Core (/build/source/src/Categories/Double/Core.agda).
agda-categories> Checking Categories.Enriched.Category.Opposite (/build/source/src/Categories/Enriched/Category/Opposite.agda).
agda-categories> Checking Categories.Enriched.Over.One (/build/source/src/Categories/Enriched/Over/One.agda).
agda-categories> Checking Categories.Enriched.Over.Setoids (/build/source/src/Categories/Enriched/Over/Setoids.agda).
agda-categories> Checking Categories.FreeObjects.Free (/build/source/src/Categories/FreeObjects/Free.agda).
agda-categories> Checking Categories.Functor.CartesianClosed (/build/source/src/Categories/Functor/CartesianClosed.agda).
agda-categories> Checking Categories.Functor.Construction.Diagonal (/build/source/src/Categories/Functor/Construction/Diagonal.agda).
agda-categories>  Checking Categories.Functor.Power (/build/source/src/Categories/Functor/Power.agda).
agda-categories> Checking Categories.Functor.Construction.FromDiscrete (/build/source/src/Categories/Functor/Construction/FromDiscrete.agda).
agda-categories> Checking Categories.Functor.Construction.Limit (/build/source/src/Categories/Functor/Construction/Limit.agda).
agda-categories> Checking Categories.Functor.Construction.ObjectRestriction (/build/source/src/Categories/Functor/Construction/ObjectRestriction.agda).
agda-categories> Checking Categories.Functor.Construction.SubCategory (/build/source/src/Categories/Functor/Construction/SubCategory.agda).
agda-categories> Checking Categories.Functor.Construction.SubCategory.Properties (/build/source/src/Categories/Functor/Construction/SubCategory/Properties.agda).
agda-categories> Checking Categories.Functor.Construction.Zero (/build/source/src/Categories/Functor/Construction/Zero.agda).
agda-categories> Checking Categories.Functor.Fibration (/build/source/src/Categories/Functor/Fibration.agda).
agda-categories>  Checking Categories.Morphism.Cartesian (/build/source/src/Categories/Morphism/Cartesian.agda).
agda-categories> Checking Categories.Functor.Groupoid (/build/source/src/Categories/Functor/Groupoid.agda).
agda-categories> Checking Categories.Functor.Hom.Properties (/build/source/src/Categories/Functor/Hom/Properties.agda).
agda-categories>  Checking Categories.Functor.Hom.Properties.Covariant (/build/source/src/Categories/Functor/Hom/Properties/Covariant.agda).
agda-categories>  Checking Categories.Functor.Hom.Properties.Contra (/build/source/src/Categories/Functor/Hom/Properties/Contra.agda).
agda-categories> Checking Categories.Functor.Instance.ConnectedComponents (/build/source/src/Categories/Functor/Instance/ConnectedComponents.agda).
agda-categories> Checking Categories.Functor.Instance.Discrete (/build/source/src/Categories/Functor/Instance/Discrete.agda).
agda-categories> Checking Categories.Functor.Instance.SetoidDiscrete (/build/source/src/Categories/Functor/Instance/SetoidDiscrete.agda).
agda-categories> Checking Categories.Functor.Monoidal.Construction.Product (/build/source/src/Categories/Functor/Monoidal/Construction/Product.agda).
agda-categories> Checking Categories.Functor.Power.Functorial (/build/source/src/Categories/Functor/Power/Functorial.agda).
agda-categories> Checking Categories.Functor.Power.NaturalTransformation (/build/source/src/Categories/Functor/Power/NaturalTransformation.agda).
agda-categories> Checking Categories.Functor.Profunctor (/build/source/src/Categories/Functor/Profunctor.agda).
agda-categories>  Checking Categories.Functor.Profunctor.FormalComposite (/build/source/src/Categories/Functor/Profunctor/FormalComposite.agda).
agda-categories> Checking Categories.Functor.Profunctor.Cograph (/build/source/src/Categories/Functor/Profunctor/Cograph.agda).
agda-categories> Checking Categories.Functor.Restriction (/build/source/src/Categories/Functor/Restriction.agda).
agda-categories> Checking Categories.GlobularSet (/build/source/src/Categories/GlobularSet.agda).
agda-categories> Checking Categories.Minus2-Category.Construction.Indiscrete (/build/source/src/Categories/Minus2-Category/Construction/Indiscrete.agda).
agda-categories> Checking Categories.Minus2-Category.Instance.One (/build/source/src/Categories/Minus2-Category/Instance/One.agda).
agda-categories> Checking Categories.Minus2-Category.Properties (/build/source/src/Categories/Minus2-Category/Properties.agda).
agda-categories> Checking Categories.Monad.Distributive (/build/source/src/Categories/Monad/Distributive.agda).
agda-categories> Checking Categories.Monad.Graded (/build/source/src/Categories/Monad/Graded.agda).
agda-categories> Checking Categories.Monad.Idempotent (/build/source/src/Categories/Monad/Idempotent.agda).
agda-categories> Checking Categories.Monad.Morphism (/build/source/src/Categories/Monad/Morphism.agda).
agda-categories> Checking Categories.Morphism.Extremal (/build/source/src/Categories/Morphism/Extremal.agda).
agda-categories> Checking Categories.Morphism.Extremal.Properties (/build/source/src/Categories/Morphism/Extremal/Properties.agda).
agda-categories> Checking Categories.Morphism.Lifts (/build/source/src/Categories/Morphism/Lifts.agda).
agda-categories> Checking Categories.Morphism.Lifts.Properties (/build/source/src/Categories/Morphism/Lifts/Properties.agda).
agda-categories> Checking Categories.Morphism.Normal (/build/source/src/Categories/Morphism/Normal.agda).
agda-categories>  Checking Categories.Object.Kernel.Properties (/build/source/src/Categories/Object/Kernel/Properties.agda).
agda-categories> Checking Categories.Morphism.Regular.Properties (/build/source/src/Categories/Morphism/Regular/Properties.agda).
agda-categories> Checking Categories.Multi.Category.Indexed (/build/source/src/Categories/Multi/Category/Indexed.agda).
agda-categories> Checking Categories.NaturalTransformation.Extranatural (/build/source/src/Categories/NaturalTransformation/Extranatural.agda).
agda-categories> Checking Categories.NaturalTransformation.Monoidal.Braided (/build/source/src/Categories/NaturalTransformation/Monoidal/Braided.agda).
agda-categories> Checking Categories.NaturalTransformation.NaturalIsomorphism.Equivalence (/build/source/src/Categories/NaturalTransformation/NaturalIsomorphism/Equivalence.agda).
agda-categories> Checking Categories.NaturalTransformation.NaturalIsomorphism.Monoidal.Braided (/build/source/src/Categories/NaturalTransformation/NaturalIsomorphism/Monoidal/Braided.agda).
agda-categories> Checking Categories.Object.Biproduct (/build/source/src/Categories/Object/Biproduct.agda).
agda-categories> Checking Categories.Object.NaturalNumbers (/build/source/src/Categories/Object/NaturalNumbers.agda).
agda-categories> Checking Categories.Object.NaturalNumbers.Parametrized (/build/source/src/Categories/Object/NaturalNumbers/Parametrized.agda).
agda-categories> Checking Categories.Object.NaturalNumbers.Parametrized.Properties.F-Algebras (/build/source/src/Categories/Object/NaturalNumbers/Parametrized/Properties/F-Algebras.agda).
agda-categories>  Checking Categories.Object.NaturalNumbers.Properties.F-Algebras (/build/source/src/Categories/Object/NaturalNumbers/Properties/F-Algebras.agda).
agda-categories> Checking Categories.Object.NaturalNumbers.Properties.Parametrized (/build/source/src/Categories/Object/NaturalNumbers/Properties/Parametrized.agda).
agda-categories> Checking Categories.Object.Product.Construction (/build/source/src/Categories/Object/Product/Construction.agda).
agda-categories> Checking Categories.Object.Subobject (/build/source/src/Categories/Object/Subobject.agda).
agda-categories> Checking Categories.Object.Subobject.Properties (/build/source/src/Categories/Object/Subobject/Properties.agda).
agda-categories> Checking Categories.Pseudofunctor.Composition (/build/source/src/Categories/Pseudofunctor/Composition.agda).
agda-categories> Checking Categories.Pseudofunctor.Hom (/build/source/src/Categories/Pseudofunctor/Hom.agda).
agda-categories> Checking Categories.Pseudofunctor.Identity (/build/source/src/Categories/Pseudofunctor/Identity.agda).
agda-categories> Checking Categories.Pseudofunctor.Instance.EnrichedUnderlying (/build/source/src/Categories/Pseudofunctor/Instance/EnrichedUnderlying.agda).
agda-categories> Checking Categories.Tactic.Category (/build/source/src/Categories/Tactic/Category.agda).
agda-categories> Checking Categories.Theory.Lawvere.Instance.Identity (/build/source/src/Categories/Theory/Lawvere/Instance/Identity.agda).
agda-categories> Checking Categories.Theory.Lawvere.Instance.Triv (/build/source/src/Categories/Theory/Lawvere/Instance/Triv.agda).
agda-categories> Checking Categories.Yoneda.Continuous (/build/source/src/Categories/Yoneda/Continuous.agda).
agda-categories> buildPhase completed in 10 minutes 58 seconds
agda-categories> Running phase: installPhase
agda-categories> Running phase: fixupPhase
agda-categories> shrinking RPATHs of ELF executables and libraries in /nix/store/bky1s5ra1vm3v6dxlqk14dyifsq5ijvb-agda-categories-0.3.0
agda-categories> checking for references to /build/ in /nix/store/bky1s5ra1vm3v6dxlqk14dyifsq5ijvb-agda-categories-0.3.0...
agda-categories> patching script interpreter paths in /nix/store/bky1s5ra1vm3v6dxlqk14dyifsq5ijvb-agda-categories-0.3.0
```
