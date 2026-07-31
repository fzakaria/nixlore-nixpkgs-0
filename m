From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Fri, 31 Jul 2026 21:45:40 +0000
Message-ID: <545312.c5147737538@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#issuecomment-5147737538
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545312`
Commit: `07e817ae144e6d2f3c43114dc08bb3563de00384`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- leanPackages.mathlib__archive
- tests.lake.weak-minimax

  :white_check_mark: 10 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible
- leanPackages.proofwidgets

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- leanPackages.mathlib__archive
- tests.lake.weak-minimax

  :white_check_mark: 10 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible
- leanPackages.proofwidgets

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- leanPackages.mathlib__archive
- tests.lake.weak-minimax

  :white_check_mark: 10 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.plausible
- leanPackages.proofwidgets

---

leanPackages.mathlib__archive
<pre>✔ [3896/8654] Built Mathlib.Order.Filter.Prod (1.6s)
✔ [3898/8654] Built Mathlib.GroupTheory.Subsemigroup.Lemmas (487ms)
✔ [3899/8654] Built Mathlib.Order.Filter.AtTopBot.Basic (1.1s)
✔ [3932/8654] Built Mathlib.Order.Filter.Curry (459ms)
✔ [3939/8654] Built Mathlib.Order.Filter.NAry (646ms)
✔ [3941/8654] Built Mathlib.Order.Filter.Lift (788ms)
✔ [4007/8654] Built Mathlib.Algebra.Order.Group.Pointwise.CompleteLattice (2.2s)
✔ [4035/8654] Built Mathlib.Order.Filter.AtTopBot.Group (881ms)
✔ [4038/8654] Built Mathlib.Order.Filter.SmallSets (583ms)
✔ [4413/8654] Built Mathlib.Order.Filter.AtTopBot.Ring (550ms)
✔ [4414/8654] Built Mathlib.Algebra.Group.Submonoid.Operations (3.8s)
✔ [4548/8654] Built Mathlib.Order.Filter.AtTopBot.Field (783ms)
✔ [4550/8654] Built Mathlib.Algebra.Order.Hom.Submonoid (431ms)
✔ [4551/8654] Built Mathlib.Algebra.GroupWithZero.Submonoid.Instances (599ms)
✔ [4552/8654] Built Mathlib.GroupTheory.Submonoid.Center (981ms)
✔ [4642/8654] Built Mathlib.GroupTheory.Congruence.Basic (1.1s)
✔ [4650/8654] Built Mathlib.GroupTheory.Submonoid.Centralizer (561ms)
Some required targets logged failures:
- ProofWidgets.Component.RefreshComponent
error: build failed</pre>

---

leanPackages.mathlib__archive
<pre>✔ [3896/8654] Built Mathlib.Order.Filter.Prod (4.6s)
✔ [3898/8654] Built Mathlib.GroupTheory.Subsemigroup.Lemmas (960ms)
✔ [3899/8654] Built Mathlib.Order.Filter.AtTopBot.Basic (3.9s)
✔ [3904/8654] Built Mathlib.Order.Filter.Curry (1.1s)
✔ [3939/8654] Built Mathlib.Order.Filter.NAry (1.6s)
✔ [3941/8654] Built Mathlib.Order.Filter.Lift (1.9s)
✔ [4007/8654] Built Mathlib.Order.Filter.SmallSets (1.3s)
✔ [4290/8654] Built Mathlib.Order.Filter.AtTopBot.Group (2.0s)
✔ [4314/8654] Built Mathlib.Algebra.Order.Group.Pointwise.CompleteLattice (7.0s)
✔ [4413/8654] Built Mathlib.Order.Filter.AtTopBot.Ring (1.3s)
✔ [4414/8654] Built Mathlib.Order.Filter.AtTopBot.Field (2.3s)
✔ [4416/8654] Built Mathlib.Algebra.Group.Submonoid.Operations (13s)
✔ [4550/8654] Built Mathlib.Algebra.Order.Hom.Submonoid (1.0s)
✔ [4551/8654] Built Mathlib.Algebra.GroupWithZero.Submonoid.Instances (1.6s)
✔ [4552/8654] Built Mathlib.GroupTheory.Submonoid.Center (3.1s)
✔ [4642/8654] Built Mathlib.GroupTheory.Congruence.Basic (3.5s)
✔ [4650/8654] Built Mathlib.GroupTheory.Submonoid.Centralizer (1.5s)
Some required targets logged failures:
- ProofWidgets.Component.RefreshComponent
error: build failed</pre>

---

leanPackages.mathlib__archive
<pre>✔ [3923/8654] Built Mathlib.Order.Filter.AtTopBot.CompleteLattice (963ms)
✔ [3924/8654] Built Mathlib.GroupTheory.Subsemigroup.Lemmas (876ms)
✔ [3925/8654] Built Mathlib.Order.Filter.AtTopBot.Basic (1.5s)
✔ [3926/8654] Built Mathlib.Order.Filter.Prod (2.2s)
✔ [3960/8654] Built Mathlib.Order.Filter.Curry (760ms)
✔ [3967/8654] Built Mathlib.Algebra.Group.Submonoid.Operations (4.2s)
✔ [4020/8654] Built Mathlib.Order.Filter.NAry (1.1s)
✔ [4022/8654] Built Mathlib.Order.Filter.AtTopBot.Group (1.0s)
✔ [4102/8654] Built Mathlib.Order.Filter.Lift (1.2s)
✔ [4168/8654] Built Mathlib.Algebra.GroupWithZero.Submonoid.Instances (855ms)
✔ [4169/8654] Built Mathlib.Algebra.Order.Hom.Submonoid (753ms)
✔ [4170/8654] Built Mathlib.Order.Filter.SmallSets (869ms)
✔ [4195/8654] Built Mathlib.Order.Filter.AtTopBot.Ring (967ms)
✔ [4518/8654] Built Mathlib.GroupTheory.Submonoid.Center (1.4s)
✔ [4640/8654] Built Mathlib.GroupTheory.Congruence.Basic (1.5s)
✔ [4648/8654] Built Mathlib.GroupTheory.Submonoid.Centralizer (741ms)
✔ [5014/8654] Built Mathlib.Order.Filter.AtTopBot.Field (1000ms)
Some required targets logged failures:
- ProofWidgets.Component.RefreshComponent
error: build failed</pre>
