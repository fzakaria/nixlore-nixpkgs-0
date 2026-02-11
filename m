From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.4 -> 4.15.7
Date: Wed, 11 Feb 2026 05:30:42 +0000
Message-ID: <489314.c3882256102@nixpkgs.nixlore.dev>
In-Reply-To: <489314@nixpkgs.nixlore.dev>
References: <489314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489314#issuecomment-3882256102
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489314`
Commit: `0c6cf2ed8fe60220b76195b20bbbc986fa361931`

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- acl2
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- simbaplusplus

  :white_check_mark: 123 packages built:

- alive2
- angr-management
- angr-management.dist
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- exo
- exo.dist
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
- key
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages.z3
- ocamlPackages_latest.opam-client
- ocamlPackages_latest.opam-solver
- ocamlPackages_latest.oui
- ocamlPackages_latest.smtml
- ocamlPackages_latest.symex
- ocamlPackages_latest.z3
- owi
- pony-corral
- ponyc
- prusa-slicer
- prusa-slicer.debug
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
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- sail-riscv
- sby
- solc
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- symcc
- ugarit
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/5j7p4xzm5vkm4kixr6jzca0dkhysr2i7-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

python313Packages.deal-solver
<pre>  /build/source/deal_solver/_theorem.py:104: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if not isinstance(subnode, astroid.FunctionDef):

tests/test_type_errors.py::test_type_error__table[prefer_fp-&quot;&quot;(2)-&#x27;str&#x27; object is not callable]
tests/test_type_errors.py::test_type_error__table[prefer_real-&quot;&quot;(2)-&#x27;str&#x27; object is not callable]
  &lt;string&gt;:1: SyntaxWarning: &#x27;str&#x27; object is not callable; perhaps you missed a comma?

tests/test_contracts/test_ensure.py::test_ok
tests/test_contracts/test_ensure.py::test_fail
tests/test_contracts/test_ensure.py::test_cannot_resolve
tests/test_contracts/test_ensure.py::test_cannot_resolve
  /build/source/deal_solver/_eval_contracts.py:86: DeprecationWarning: importing &#x27;Lambda&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if not isinstance(contract, astroid.Lambda):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
=============== 1 failed, 6590 passed, 21411 warnings in 54.47s ================</pre>

python314Packages.deal-solver
<pre>    if type(expr.parent) is astroid.ClassDef:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
========== 5 failed, 6586 passed, 21407 warnings in 76.47s (0:01:16) ===========</pre>

python314Packages.tinygrad
<pre>    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/i57s7s5lfzkwcgdxhkdxxa0pj27a2m4y-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1474: 129 warnings
  /nix/store/i57s7s5lfzkwcgdxhkdxxa0pj27a2m4y-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/i57s7s5lfzkwcgdxhkdxxa0pj27a2m4y-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1474: 129 warnings
  /nix/store/i57s7s5lfzkwcgdxhkdxxa0pj27a2m4y-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

test/unit/test_dtype_spec.py::TestTypeSpec::test_dtype_str_arg
  /build/source/tinygrad/tensor.py:156: RuntimeWarning: invalid value encountered in cast
    data = _fromnp(data.astype(npdtype) if _dtype is not None and (npdtype:=_to_np_dtype(_dtype)) is not None else data)  # type: ignore [name-defined]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 29501.81ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2467 passed, 534 skipped, 45 xfailed, 388 warnings in 258.40s (0:04:18) =</pre>

simbaplusplus
<pre>/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/4s30hy5240j3rvn10w4v55c9xvdn2slb-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/4s30hy5240j3rvn10w4v55c9xvdn2slb-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/SiMBA++.dir/build.make:93: CMakeFiles/SiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/SiMBA++.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/LSiMBA++.dir/build.make:93: CMakeFiles/LSiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/LSiMBA++.dir/all] Error 2
make[2]: *** [CMakeFiles/SiMBAPass.dir/build.make:121: CMakeFiles/SiMBAPass.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1246: CMakeFiles/SiMBAPass.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
