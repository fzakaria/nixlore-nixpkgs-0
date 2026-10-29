From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] z3: 5.1.0 -> 5.3.2
Date: Thu, 29 Oct 2026 12:41:30 +0000
Message-ID: <579961.c6496954822@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961#issuecomment-6496954822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579961`
Commit: `728c5a2e0c5c00f8ffb918144f2fb04d18560529`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- python314Packages.pysfcgal
- z3-tptp
- python313Packages.pysfcgal
- python313Packages.tinygrad
- isabelle
- tlaps
- python314Packages.tinygrad
- isabelle-components.isabelle-linter

  ✅ 85 packages built:

- acl2
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-z3
- haskellPackages.z3
- iprover
- haskellPackages.rest-rewrite
- alive2
- haskellPackages.hz3
- circt
- haskellPackages.hasmtlib
- klee
- haskellPackages.liquid-fixpoint
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell
- ocamlPackages.z3 (ocamlPackages_latest.z3)
- haskellPackages.sbv
- haskellPackages.grisette
- haskellPackages.crackNum
- haskellPackages.linearEqSolver
- haskellPackages.copilot-theorem
- haskellPackages.copilot-language
- haskellPackages.copilot-libraries
- haskellPackages.copilot
- ponyc
- openshell
- hal-hardware-analyzer
- pony-corral
- ocamlPackages.opam-solver (ocamlPackages_latest.opam-solver)
- ocamlPackages.opam-client (ocamlPackages_latest.opam-client)
- ocamlPackages.oui (ocamlPackages_latest.oui)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- glasgow
- python313Packages.amaranth-soc
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.deal-solver
- python313Packages.model-checker
- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- python313Packages.z3-solver
- python314Packages.amaranth
- python313Packages.cynthion
- python314Packages.amaranth-soc
- ocamlPackages.symex (ocamlPackages_latest.symex)
- python314Packages.angr
- python314Packages.amaranth-boards
- cynthion
- python313Packages.tilelang
- python314Packages.deal-solver
- fstar
- python314Packages.angrcli
- python314Packages.luna-usb
- python314Packages.luna-soc
- python314Packages.model-checker
- python314Packages.cynthion
- python314Packages.angrop
- python314Packages.deal
- z3 (python314Packages.z3-solver)
- python313Packages.angr
- sby
- python314Packages.tilelang
- python313Packages.angrcli
- python314Packages.icontract
- python314Packages.pylddwrap
- simbaplusplus
- solc
- python313Packages.angrop
- vampire
- super-slicer (super-slicer-latest)
- python313Packages.deal
- owi
- sail-riscv
- python313Packages.icontract
- symcc
- python313Packages.pylddwrap
- super-slicer-beta
- prusa-slicer
- ugarit
- boogie (dotnetPackages.Boogie)
- dafny
- angr-management
- python314Packages.bap
- python313Packages.bap
- ghidra-extensions.kaiju
- key

---

Error logs: `x86_64-linux`

z3-tptp
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mdz56pw0d08dp5k28bpqscx1qz9kv1v7-source
source root is source/examples/tptp
chmod: cannot access &#x27;source/examples/tptp&#x27;: No such file or directory</pre>

python313Packages.tinygrad
<pre>                    )._replication_pad(input, pad)
&gt;       return torch._C._nn.pad(input, pad, mode, value)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)

/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/nn/functional.py:5849: RuntimeError
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 479.43s (0:07:59) ======</pre>

isabelle
<pre>*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 156 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 172 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 120 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 94 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 81 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 65 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 74 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 26 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
Unfinished session(s): HOL-SMT_Examples

Finished at Thu Oct 29 11:27:54 GMT 2026
0:02:45 elapsed time, 0:01:34 cpu time, factor 0.57</pre>

python314Packages.tinygrad
<pre>&gt;       return torch._C._nn.pad(input, pad, mode, value)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)

/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/nn/functional.py:5849: RuntimeError
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 9.189684961922467 not less than 9.0 : should exit immediately on emulator exception, took 9.2s
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
===== 3 failed, 4501 passed, 779 skipped, 33 xfailed in 366.15s (0:06:06) ======</pre>
