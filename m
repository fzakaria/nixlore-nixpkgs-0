From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] z3: 5.1.0 -> 5.3.2
Date: Fri, 30 Oct 2026 00:19:48 +0000
Message-ID: <579961.c6511716912@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961#issuecomment-6511716912
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 35a249035ced9f9c4c79432703cd347c3083c1ca → 728c5a2e0c5c00f8ffb918144f2fb04d18560529

Expand this for a reproducible command.
```sh
npb --base 35a249035ced9f9c4c79432703cd347c3083c1ca --head 728c5a2e0c5c00f8ffb918144f2fb04d18560529 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 16 packages
- `haskellPackages.copilot-language_4_7`
- `haskellPackages.copilot-libraries_4_7`
- `haskellPackages.copilot_4_7`
- `haskellPackages.liquid-fixpoint_0_9_6_3_5`
- `haskellPackages.liquidhaskell-boot_0_9_12_2_1`
- `haskellPackages.liquidhaskell_0_9_12_2_1`
- `haskellPackages.ogma-core_1_13_0`
- `haskellPackages.sbv_14_0`
- `isabelle`
- `python313Packages.tinygrad.tests.withCuda`
- `python313Packages.tinygrad.tests.withRocm`
- `python313Packages.tinygrad`
- `python314Packages.tinygrad.tests.withCuda`
- `python314Packages.tinygrad.tests.withRocm`
- `python314Packages.tinygrad`
- `z3-tptp`

🚫 → 🚫 · 6 packages (5 unique)
- `isabelle-components.isabelle-linter`
- `isabelle.tests.linter` = `isabelle-components.isabelle-linter.tests.linter`
- `python313Packages.pysfcgal`
- `python314Packages.pysfcgal`
- `tlaps`

✅ → ✅ · 104 packages (93 unique)
- `acl2`
- `alive2`
- `angr-management.tests.smoke`
- `angr-management`
- `boogie` = `dotnetPackages.Boogie`
- `circt`
- `cynthion`
- `dafny.tests.verify`
- `dafny`
- `fstar`
- `ghidra-extensions.kaiju`
- `glasgow`
- `hal-hardware-analyzer`
- `haskellPackages.copilot-language`
- `haskellPackages.copilot-libraries`
- `haskellPackages.copilot-theorem`
- `haskellPackages.copilot`
- `haskellPackages.crackNum`
- `haskellPackages.grisette`
- `haskellPackages.hasmtlib`
- `haskellPackages.hz3`
- `haskellPackages.linearEqSolver`
- `haskellPackages.liquid-fixpoint`
- `haskellPackages.liquidhaskell-boot`
- `haskellPackages.liquidhaskell`
- `haskellPackages.rest-rewrite`
- `haskellPackages.sbv`
- `haskellPackages.smtlib-backends-process`
- `haskellPackages.smtlib-backends-z3`
- `haskellPackages.z3`
- `iprover`
- `key`
- `klee`
- `ocamlPackages.opam-client` = `ocamlPackages_latest.opam-client`
- `ocamlPackages.opam-solver` = `ocamlPackages_latest.opam-solver`
- `ocamlPackages.oui` = `ocamlPackages_latest.oui`
- `ocamlPackages.smtml` = `ocamlPackages_latest.smtml`
- `ocamlPackages.symex` = `ocamlPackages_latest.symex`
- `ocamlPackages.z3` = `ocamlPackages_latest.z3`
- `openshell`
- `owi`
- `pony-corral` = `ponyc.tests.pony-corral`
- `ponyc`
- `prusa-slicer`
- `python313Packages.amaranth-boards`
- `python313Packages.amaranth-soc`
- `python313Packages.amaranth`
- `python313Packages.angr.tests.smoke`
- `python313Packages.angr`
- `python313Packages.angrcli`
- `python313Packages.angrop`
- `python313Packages.bap`
- `python313Packages.cynthion`
- `python313Packages.deal-solver`
- `python313Packages.deal`
- `python313Packages.icontract`
- `python313Packages.luna-soc`
- `python313Packages.luna-usb`
- `python313Packages.model-checker`
- `python313Packages.pylddwrap`
- `python313Packages.tilelang`
- `python313Packages.z3-solver.tests.pkg-config`
- `python313Packages.z3-solver`
- `python314Packages.amaranth-boards`
- `python314Packages.amaranth-soc`
- `python314Packages.amaranth`
- `python314Packages.angr.tests.smoke`
- `python314Packages.angr`
- `python314Packages.angrcli`
- `python314Packages.angrop`
- `python314Packages.bap`
- `python314Packages.cynthion`
- `python314Packages.deal-solver`
- `python314Packages.deal`
- `python314Packages.icontract`
- `python314Packages.luna-soc`
- `python314Packages.luna-usb`
- `python314Packages.model-checker`
- `python314Packages.pylddwrap`
- `python314Packages.tilelang`
- `sail-riscv`
- `sby`
- `simbaplusplus`
- `solc.tests.solcWithTests`
- `solc`
- `super-slicer-beta`
- `super-slicer` = `super-slicer-latest`
- `symcc`
- `ugarit`
- `vampire.tests.debug-build-with-tests`
- `vampire`
- `z3.tests.pkg-config` = `python314Packages.z3-solver.tests.pkg-config`
- `z3` = `python314Packages.z3-solver`

❔ → ❔ · 1 package
- `owi.tests.owi`
