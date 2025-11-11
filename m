From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.3 -> 4.15.4
Date: Tue, 11 Nov 2025 07:57:10 +0000
Message-ID: <460356.r3446705776@nixpkgs.nixlore.dev>
In-Reply-To: <460356@nixpkgs.nixlore.dev>
References: <460356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460356#pullrequestreview-3446705776
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tinygrad (and exo, downstream of it) was flaky and passed on a rerun, the remainder were already failing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460356`
Commit: `1074781d345dd31d1096121681a897f28edc62e4`

---
### `x86_64-linux`

  :fast_forward: 92 packages marked as broken and skipped:

- haskellPackages.Quelea
- haskellPackages.Quelea.doc
- haskellPackages.arduino-copilot
- haskellPackages.arduino-copilot.doc
- haskellPackages.camfort
- haskellPackages.camfort.doc
- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-frp-sketch
- haskellPackages.copilot-frp-sketch.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.copilot-verifier
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- haskellPackages.cryptol
- haskellPackages.cryptol.data
- haskellPackages.expressions-z3
- haskellPackages.expressions-z3.doc
- haskellPackages.ez3
- haskellPackages.ez3.doc
- haskellPackages.grisette
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.grisette.doc
- haskellPackages.hedgehog-gen-json
- haskellPackages.hedgehog-gen-json.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc
- haskellPackages.liquid-base
- haskellPackages.liquid-base.data
- haskellPackages.liquid-base.doc
- haskellPackages.liquid-bytestring
- haskellPackages.liquid-bytestring.data
- haskellPackages.liquid-bytestring.doc
- haskellPackages.liquid-containers
- haskellPackages.liquid-containers.data
- haskellPackages.liquid-containers.doc
- haskellPackages.liquid-ghc-prim
- haskellPackages.liquid-ghc-prim.data
- haskellPackages.liquid-ghc-prim.doc
- haskellPackages.liquid-parallel
- haskellPackages.liquid-parallel.doc
- haskellPackages.liquid-platform
- haskellPackages.liquid-platform.doc
- haskellPackages.liquid-prelude
- haskellPackages.liquid-prelude.doc
- haskellPackages.liquid-vector
- haskellPackages.liquid-vector.doc
- haskellPackages.locked-poll
- haskellPackages.locked-poll.doc
- haskellPackages.ntha
- haskellPackages.ntha.data
- haskellPackages.ntha.doc
- haskellPackages.quick-process
- haskellPackages.quickcheck-regex
- haskellPackages.quickcheck-regex.doc
- haskellPackages.quickcheck-relaxng
- haskellPackages.quickcheck-relaxng.doc
- haskellPackages.regex-genex
- haskellPackages.regex-genex.doc
- haskellPackages.safe-coupling
- haskellPackages.safe-coupling.doc
- haskellPackages.sbv
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbv.data
- haskellPackages.sbv.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.sbv_12_2
- haskellPackages.sbv_12_2.data
- haskellPackages.sbv_12_2.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.sketch-frp-copilot
- haskellPackages.sketch-frp-copilot.doc
- haskellPackages.target
- haskellPackages.target.doc
- haskellPackages.verifiable-expressions
- haskellPackages.verifiable-expressions.doc
- haskellPackages.z3-encoding
- haskellPackages.z3-encoding.doc
- haskellPackages.zephyr-copilot
- haskellPackages.zephyr-copilot.doc
- klee
- libbap

  :x: 12 packages failed to build:

- exo
- exo.dist
- haskellPackages.liquid-fixpoint_0_9_6_3_3
- haskellPackages.liquid-fixpoint_0_9_6_3_3.doc
- haskellPackages.liquidhaskell-boot_0_9_12_2
- haskellPackages.liquidhaskell-boot_0_9_12_2.doc
- haskellPackages.liquidhaskell_0_9_12_2
- haskellPackages.liquidhaskell_0_9_12_2.doc
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist

  :white_check_mark: 138 packages built:

- acl2
- alive2
- boogie
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- foundry
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.copilot-visualizer
- haskellPackages.copilot-visualizer.data
- haskellPackages.copilot-visualizer.doc
- haskellPackages.copilot.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.liquidhaskell.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- isabelle
- isabelle-components.isabelle-linter
- key
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.z3
- owi
- pony-corral
- ponyc
- prusa-slicer
- prusa-slicer.debug
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.deal
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- python312Packages.z3-solver (python312Packages.z3-solver.dev, python312Packages.z3-solver.lib, python312Packages.z3-solver.python)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- z3.python (python313Packages.z3-solver)
- sail-riscv
- sby
- simbaplusplus
- solc
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- symcc
- tlaps
- ugarit
- vampire
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `x86_64-linux`

haskellPackages.liquid-fixpoint_0_9_6_3_3
<pre>        Use -p '/cvc5-pos.test00-par.fq/' to rerun this test only.
      test00.fq:              /bin/sh: fixpoint: not found

FAIL
        tests/test.hs:170:
        Wrong exit code
        expected: ExitSuccess
         but got: ExitFailure 127
        Use -p '/cvc5-pos.test00.fq/' to rerun this test only.
      coerce0.fq:             /bin/sh: fixpoint: not found

FAIL
        tests/test.hs:170:
        Wrong exit code
        expected: ExitSuccess
         but got: ExitFailure 127
        Use -p '/cvc5-pos.coerce0.fq/' to rerun this test only.
Test suite test: FAIL
Test suite logged to: dist/test/liquid-fixpoint-0.9.6.3.3-test.log
1 of 2 test suites (1 of 2 test cases) passed.</pre>

haskellPackages.liquidhaskell-boot_0_9_12_2
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Replace Cabal file with edited version from mirror://hackage/liquidhaskell-boot-0.9.12.2/revision/1.cabal.
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.h5oQfp9Upm/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.h5oQfp9Upm/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/angdk0w8v2snpbm2kn598h90yb97ny90-liquidhaskell-boot-0.9.12.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/8b6w97qhvkq06dc4w339062i78aahdni-liquidhaskell-boot-0.9.12.2-doc/share/doc/liquidhaskell-boot-0.9.12.2 --with-gcc=gcc --package-db=/build/tmp.h5oQfp9Upm/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/s58723hvjaaq0qs3h61mn64mwp7044wj-ncurses-6.5/lib --extra-lib-dirs=/nix/store/cyw33ds8cfwj1c6740llq1mzk4iinspp-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/9yyfg7f6d9v53cw7rn090d6dfsg3vld0-elfutils-0.193/lib --extra-lib-dirs=/nix/store/sd9c9h940yv36386mvyq2vqmyv80qnsc-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/krmgqvd5cgl3hvlq39blhhwp174gbp97-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/60wn7mh7i15g9wfd5icqr9sqb20kfc9m-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-boot-0.9.12.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc >=9.12 && <9.13, liquid-fixpoint ==0.9.6.3.3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-9637:Distribution.Simple.Configure
</pre>

haskellPackages.liquidhaskell_0_9_12_2
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.hHV11milqo/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.hHV11milqo/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/99ld68gizfcx847wfgk7gpcd63i77bnl-liquidhaskell-0.9.12.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/38z1rd2msdcqlvx9cj5285yqsss1wmms-liquidhaskell-0.9.12.2-doc/share/doc/liquidhaskell-0.9.12.2 --with-gcc=gcc --package-db=/build/tmp.hHV11milqo/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/s58723hvjaaq0qs3h61mn64mwp7044wj-ncurses-6.5/lib --extra-lib-dirs=/nix/store/cyw33ds8cfwj1c6740llq1mzk4iinspp-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/9yyfg7f6d9v53cw7rn090d6dfsg3vld0-elfutils-0.193/lib --extra-lib-dirs=/nix/store/sd9c9h940yv36386mvyq2vqmyv80qnsc-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/krmgqvd5cgl3hvlq39blhhwp174gbp97-numactl-2.0.18/lib --extra-include-dirs=/nix/store/yvlmm2gmxqnphqwrymf9d1yc5w4q0ndz-z3-4.15.4-dev/include --extra-lib-dirs=/nix/store/yvlmm2gmxqnphqwrymf9d1yc5w4q0ndz-z3-4.15.4-dev/lib --extra-lib-dirs=/nix/store/rayps1ll6v161xna759lh2ib8lsxkr3k-z3-4.15.4-lib/lib --extra-lib-dirs=/nix/store/60wn7mh7i15g9wfd5icqr9sqb20kfc9m-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-0.9.12.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    liquidhaskell-boot ==0.9.12.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-9637:Distribution.Simple.Configure
</pre>

python312Packages.tinygrad
<pre>test/test_ops.py::TestOps::test_slice_fancy_indexing_list_with_tensors
  /build/source/test/test_ops.py:2770: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:345.)
    helper_test_op([(2,5,6,5,3,4)], lambda x: x[[a,1]], lambda x: x[[i,1]])

test/test_ops.py::TestOps::test_slice_fancy_indexing_list_with_tensors
  /build/source/test/test_ops.py:2771: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:345.)
    helper_test_op([(2,5,6,5,3,4)], lambda x: x[[a,[1,1]]], lambda x: x[[i,[1,1]]])

test/test_ops.py::TestOps::test_slice_fancy_indexing_list_with_tensors
  /build/source/test/test_ops.py:2772: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:345.)
    helper_test_op([(2,5,6,5,3,4)], lambda x: x[[a,(1,1)]], lambda x: x[[i,(1,1)]])

test/test_ops.py::TestOps::test_slice_fancy_indexing_list_with_tensors
  /build/source/test/test_ops.py:2773: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:345.)
    helper_test_op([(2,5,6,5,3,4)], lambda x: x[[a,b,c,d,e]], lambda x: x[[i,j,k,o,p]])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_device.py::TestRunAsModule::test_module_runs - subprocess.TimeoutExpired: Command '['/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/bin/python3.12', '-m', 'tinygrad.device']' timed out after 10 seconds
= 1 failed, 2642 passed, 377 skipped, 69 xfailed, 70 warnings in 420.94s (0:07:00) =</pre>

python313Packages.tinygrad
<pre>  /build/source/test/test_transcendental.py:99: RuntimeWarning: overflow encountered in cast
    _test_value(fmin * scale)

test/test_transcendental.py::TestFromFuzzer::test_log2
  /build/source/test/test_transcendental.py:100: RuntimeWarning: overflow encountered in cast
    _test_value(-fmin * scale)

test/test_transcendental.py::TestFromFuzzer::test_log2
  /build/source/test/test_transcendental.py:96: RuntimeWarning: divide by zero encountered in log2
    np.testing.assert_allclose(Tensor([n], dtype=dtype).log2().numpy(), np.log2(np.array([n], dtype=_to_np_dtype(dtype))), atol=ulp, rtol=1e-5)

test/unit/test_viz.py::TestVizGC::test_gc
  /build/source/test/unit/test_viz.py:196: FutureWarning: `torch.distributed.reduce_op` is deprecated, please use `torch.distributed.ReduceOp` instead
    return sum([isinstance(x, Buffer) for x in gc.get_objects()])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_fusion_op.py::TestFusionOp::test_recursive_add - AssertionError: 2.3629662308376282 not less than 2.0
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded('Test took 37615.43ms, which exceeds the deadline of 20000.00ms') [single exception in FlakyFailure]
= 2 failed, 2641 passed, 377 skipped, 69 xfailed, 70 warnings in 485.48s (0:08:05) =</pre>

Reviewed-by: numinit <numinit@users.noreply.github.com>
