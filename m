From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Sat, 15 Aug 2026 23:45:20 +0000
Message-ID: <545312.c5304787179@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#issuecomment-5304787179
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545312`
Commit: `51bbef6a4eec657aa8f901f7d78292708d3e9b8a`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.mathlib__archive
- leanPackages.proofwidgets
- tests.lake.weak-minimax

  :white_check_mark: 6 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.mathlib__archive
- leanPackages.proofwidgets
- tests.lake.weak-minimax

  :white_check_mark: 6 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.mathlib__archive
- leanPackages.proofwidgets
- tests.lake.weak-minimax

  :white_check_mark: 6 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible

---

Error logs: `x86_64-linux`

leanPackages.Qq
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
buildLakePackage: building default targets
✔ [2/16] Built Qq.ForLean.Do (3.4s)
✔ [3/16] Built Qq.ForLean.ToExpr (4.9s)
✖ [4/16] Building Qq.Typ (4.9s)
trace: .&gt; LEAN_PATH=/build/source/.lake/build/lib/lean /nix/store/8i2vhvf4rxrhzh2b29drwfc32q8ba03w-lean4-4.33.0/bin/lean /build/source/Qq/Typ.lean -o /build/source/.lake/build/lib/lean/Qq/Typ.olean -i /build/source/.lake/build/lib/lean/Qq/Typ.ilean -c /build/source/.lake/build/ir/Qq/Typ.c --setup /build/source/.lake/build/ir/Qq/Typ.setup.json --json
error: Qq/Typ.lean:71:17: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Qq/Typ.lean:71:27: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Lean exited with code 1
✔ [5/16] Built Qq.SortLocalDecls (4.9s)
✔ [6/16] Built Qq.ForLean.ReduceEval (6.1s)
Some required targets logged failures:
- Qq.Typ
error: build failed</pre>

leanPackages.batteries
<pre>this : All p (b✝.append c✝)
l✝ : RBNode α✝
x✝ : ∀ (a : RBNode α✝) (x : α✝) (b : RBNode α✝), ¬b✝.append c✝ = node red a x b
⊢ All p (a✝.balLeft x✝¹ (node black (b✝.append c✝) y✝ d✝))
warning: Batteries/Recycling/RBTree/WF.lean:358:46: This simp argument is unused:
  All.balLeft

Hint: Omit it from the simp argument list.
  [apply] simp_all

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
error: Lean exited with code 1
Some required targets logged failures:
- Batteries.Data.ByteArray
- Batteries.Lean.LawfulMonadLift
- Batteries.Data.BinaryHeap.Basic
- Batteries.Recycling.MonadSatisfying.Basic
- Batteries.Tactic.Alias
- Batteries.Recycling.RBTree.WF
error: build failed</pre>

leanPackages.proofwidgets
<pre>error: Lean exited with code 1
✔ [14/31] Built ProofWidgets.Component.Panel.Basic (1.5s)
✔ [15/31] Built ProofWidgets.Component.Recharts (1.8s)
✔ [16/31] Built ProofWidgets.Component.Panel.GoalTypePanel (1.3s)
✔ [17/31] Built ProofWidgets.Component.Panel.SelectionPanel (1.5s)
✔ [18/31] Built ProofWidgets.Data.Html (3.4s)
✔ [19/31] Built ProofWidgets.Component.FilterDetails (1.7s)
✔ [20/31] Built ProofWidgets.Component.HtmlDisplay (1.7s)
✔ [21/31] Built ProofWidgets.Component.PenroseDiagram (1.9s)
✔ [22/31] Built ProofWidgets.Component.OfRpcMethod (2.0s)
✔ [23/31] Built ProofWidgets.Presentation.Expr (2.3s)
✔ [24/31] Built ProofWidgets.Component.RefreshComponent (2.8s)
✔ [25/31] Built ProofWidgets.Data.Svg (3.2s)
✔ [26/31] Built ProofWidgets.Component.ForceGraphDisplay (3.3s)
✔ [27/31] Built ProofWidgets.Extra.CheckHighlight (1.8s)
✔ [28/31] Built ProofWidgets.Component.GraphDisplay (1.9s)
✔ [29/31] Built ProofWidgets.Component.InteractiveSvg (2.3s)
Some required targets logged failures:
- ProofWidgets.Component.MakeEditLink
error: build failed</pre>

---

Error logs: `aarch64-linux`

leanPackages.Qq
<pre>Running phase: buildPhase
buildLakePackage: building default targets
✖ [2/16] Building Qq.Typ (2.1s)
trace: .&gt; LEAN_PATH=/build/source/.lake/build/lib/lean /nix/store/kgd2q7crczj6mbw7y5rkr6g3gzzmkwzr-lean4-4.33.0/bin/lean /build/source/Qq/Typ.lean -o /build/source/.lake/build/lib/lean/Qq/Typ.olean -i /build/source/.lake/build/lib/lean/Qq/Typ.ilean -c /build/source/.lake/build/ir/Qq/Typ.c --setup /build/source/.lake/build/ir/Qq/Typ.setup.json --json
error: Qq/Typ.lean:71:17: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Qq/Typ.lean:71:27: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Lean exited with code 1
✔ [3/16] Built Qq.ForLean.ToExpr (2.2s)
✔ [4/16] Built Qq.ForLean.ReduceEval (2.5s)
✔ [9/16] Built Qq.SortLocalDecls (2.4s)
✔ [13/16] Built Qq.ForLean.Do (2.6s)
Some required targets logged failures:
- Qq.Typ
error: build failed</pre>

leanPackages.batteries
<pre>warning: Batteries/Recycling/RBTree/WF.lean:358:46: This simp argument is unused:
  All.balLeft

Hint: Omit it from the simp argument list.
  [apply] simp_all

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
error: Lean exited with code 1
✔ [377/382] Built Batteries.Data.BinomialHeap.Basic:c.o (3.5s)
✔ [378/382] Built Batteries.Tactic.Trans:c.o (16s)
✔ [379/382] Built Batteries.Recycling.RBTree.Basic:c.o (10s)
✔ [380/382] Built Batteries.Tactic.GeneralizeProofs:c.o (17s)
Some required targets logged failures:
- Batteries.Lean.LawfulMonadLift
- Batteries.Data.ByteArray
- Batteries.Recycling.MonadSatisfying.Basic
- Batteries.Data.BinaryHeap.Basic
- Batteries.Tactic.Alias
- Batteries.Recycling.RBTree.WF
error: build failed</pre>

leanPackages.proofwidgets
<pre>✔ [13/31] Built ProofWidgets.Component.Panel.Basic (955ms)
✔ [14/31] Built ProofWidgets.Component.GraphvizDisplay (1.3s)
✔ [15/31] Built ProofWidgets.Component.Panel.GoalTypePanel (536ms)
✔ [16/31] Built ProofWidgets.Component.Recharts (1.6s)
✔ [17/31] Built ProofWidgets.Component.Panel.SelectionPanel (1.2s)
✔ [18/31] Built ProofWidgets.Data.Html (3.8s)
✔ [19/31] Built ProofWidgets.Component.FilterDetails (760ms)
✔ [20/31] Built ProofWidgets.Component.HtmlDisplay (898ms)
✔ [21/31] Built ProofWidgets.Component.OfRpcMethod (1.0s)
✔ [22/31] Built ProofWidgets.Component.PenroseDiagram (1.3s)
✔ [23/31] Built ProofWidgets.Component.RefreshComponent (1.4s)
✔ [24/31] Built ProofWidgets.Presentation.Expr (1.6s)
✔ [25/31] Built ProofWidgets.Extra.CheckHighlight (1.1s)
✔ [26/31] Built ProofWidgets.Data.Svg (2.2s)
✔ [27/31] Built ProofWidgets.Component.ForceGraphDisplay (2.7s)
✔ [28/31] Built ProofWidgets.Component.GraphDisplay (637ms)
✔ [29/31] Built ProofWidgets.Component.InteractiveSvg (1.7s)
Some required targets logged failures:
- ProofWidgets.Component.MakeEditLink
error: build failed</pre>

---

Error logs: `aarch64-darwin`

leanPackages.Qq
<pre>Running phase: buildPhase
buildLakePackage: building default targets
✔ [2/16] Built Qq.ForLean.ReduceEval (744ms)
✔ [3/16] Built Qq.ForLean.ToExpr (676ms)
✖ [4/16] Building Qq.Typ (669ms)
trace: .&gt; LEAN_PATH=/nix/var/nix/builds/nix-96989-2917886346/source/.lake/build/lib/lean /nix/store/gvhj3syv23jmka1381dd6qxrk014vbdn-lean4-4.33.0/bin/lean /nix/var/nix/builds/nix-96989-2917886346/source/Qq/Typ.lean -o /nix/var/nix/builds/nix-96989-2917886346/source/.lake/build/lib/lean/Qq/Typ.olean -i /nix/var/nix/builds/nix-96989-2917886346/source/.lake/build/lib/lean/Qq/Typ.ilean -c /nix/var/nix/builds/nix-96989-2917886346/source/.lake/build/ir/Qq/Typ.c --setup /nix/var/nix/builds/nix-96989-2917886346/source/.lake/build/ir/Qq/Typ.setup.json --json
error: Qq/Typ.lean:71:17: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Qq/Typ.lean:71:27: failed to synthesize instance of type class
  ToMessageData (Quoted α)

Hint: Type class instance resolution failures can be inspected with the `set_option trace.Meta.synthInstance true` command.
error: Lean exited with code 1
✔ [9/16] Built Qq.ForLean.Do (725ms)
✔ [13/16] Built Qq.SortLocalDecls (751ms)
Some required targets logged failures:
- Qq.Typ
error: build failed</pre>

leanPackages.batteries
<pre>this : All p (b✝.append c✝)
l✝ : RBNode α✝
x✝ : ∀ (a : RBNode α✝) (x : α✝) (b : RBNode α✝), ¬b✝.append c✝ = node red a x b
⊢ All p (a✝.balLeft x✝¹ (node black (b✝.append c✝) y✝ d✝))
warning: Batteries/Recycling/RBTree/WF.lean:358:46: This simp argument is unused:
  All.balLeft

Hint: Omit it from the simp argument list.
  [apply] simp_all

Note: This linter can be disabled with `set_option linter.unusedSimpArgs false`
error: Lean exited with code 1
Some required targets logged failures:
- Batteries.Data.ByteArray
- Batteries.Data.BinaryHeap.Basic
- Batteries.Lean.LawfulMonadLift
- Batteries.Recycling.MonadSatisfying.Basic
- Batteries.Tactic.Alias
- Batteries.Recycling.RBTree.WF
error: build failed</pre>

leanPackages.proofwidgets
<pre>of type `Char`
error: Lean exited with code 1
✔ [15/31] Built ProofWidgets.Component.Recharts (1.5s)
✔ [16/31] Built ProofWidgets.Component.Panel.GoalTypePanel (837ms)
✔ [17/31] Built ProofWidgets.Data.Html (2.4s)
✔ [18/31] Built ProofWidgets.Component.Panel.SelectionPanel (1.1s)
✔ [19/31] Built ProofWidgets.Component.FilterDetails (1.1s)
✔ [20/31] Built ProofWidgets.Component.RefreshComponent (983ms)
✔ [21/31] Built ProofWidgets.Component.HtmlDisplay (1.4s)
✔ [22/31] Built ProofWidgets.Presentation.Expr (1.2s)
✔ [23/31] Built ProofWidgets.Component.ForceGraphDisplay (1.6s)
✔ [24/31] Built ProofWidgets.Component.OfRpcMethod (1.7s)
✔ [25/31] Built ProofWidgets.Component.PenroseDiagram (1.7s)
✔ [26/31] Built ProofWidgets.Data.Svg (2.0s)
✔ [27/31] Built ProofWidgets.Component.GraphDisplay (555ms)
✔ [28/31] Built ProofWidgets.Extra.CheckHighlight (746ms)
✔ [29/31] Built ProofWidgets.Component.InteractiveSvg (660ms)
Some required targets logged failures:
- ProofWidgets.Component.MakeEditLink
error: build failed</pre>
