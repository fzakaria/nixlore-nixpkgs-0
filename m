From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.8 -> 4.16.0
Date: Mon, 06 Apr 2026 08:18:41 +0000
Message-ID: <493100.c4191095649@nixpkgs.nixlore.dev>
In-Reply-To: <493100@nixpkgs.nixlore.dev>
References: <493100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493100#issuecomment-4191095649
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once more, with vigor

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493100`
Commit: `2930054a0da19f4c3a8303172c2e58a8e1624a7b`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- acl2
- angr-management
- angr-management.dist
- exo
- exo.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- simbaplusplus

  :white_check_mark: 106 packages built:

- alive2
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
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
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- key
- ocamlPackages.opam-client (ocamlPackages_latest.opam-client)
- ocamlPackages.opam-solver (ocamlPackages_latest.opam-solver)
- ocamlPackages.oui (ocamlPackages_latest.oui)
- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- ocamlPackages.symex (ocamlPackages_latest.symex)
- ocamlPackages.z3 (ocamlPackages_latest.z3)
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
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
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

Error logs: `x86_64-linux`

acl2
<pre>Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-user-defs.cert on 06-Apr-2026 07:42:37.955
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-user-defs.cert (7.811s) at 06-Apr-2026 07:42:45.777
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-lemmas.cert on 06-Apr-2026 07:42:45.812
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/doppelgangers.cert (175.137s) at 06-Apr-2026 07:43:42.247
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/defattach-demo.cert on 06-Apr-2026 07:43:42.295
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-apply.cert on 06-Apr-2026 07:43:42.302
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/defattach-demo.cert (4.398s) at 06-Apr-2026 07:43:46.701
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-apply.cert (11.567s) at 06-Apr-2026 07:43:53.896
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-user-defs.cert on 06-Apr-2026 07:43:53.968
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-user-defs.cert (7.500s) at 06-Apr-2026 07:44:01.479
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-lemmas.cert on 06-Apr-2026 07:44:01.524
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-lemmas.cert (203.793s) at 06-Apr-2026 07:46:09.610
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/all-warrants-valid.cert on 06-Apr-2026 07:46:09.676
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/all-warrants-valid.cert (2.997s) at 06-Apr-2026 07:46:12.677
make[1]: Leaving directory &#x27;/nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model&#x27;
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-lemmas.cert (281.318s) at 06-Apr-2026 07:48:42.847
Making /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/all-warrants-valid.cert on 06-Apr-2026 07:48:42.903
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/all-warrants-valid.cert (2.947s) at 06-Apr-2026 07:48:45.859
make[1]: Leaving directory &#x27;/nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/projects/apply-model-2&#x27;
Built /nix/store/ys6fzkqjh99i7qx62mqgyp4n0xi59n0a-acl2-8.6/share/acl2/books/system/fmt-support.cert (1101.831s) at 06-Apr-2026 07:50:14.571</pre>

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 32029.83ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 147 warnings in 557.85s (0:09:17) =</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 19081 warnings in 40.50s ================</pre>

python314Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 64437.58ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 147 warnings in 544.44s (0:09:04) =</pre>

simbaplusplus
<pre>/nix/store/v4va7gllsi2rk5lashq0kjm3sj5vpifm-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/v4va7gllsi2rk5lashq0kjm3sj5vpifm-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/v4va7gllsi2rk5lashq0kjm3sj5vpifm-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/LSiMBA++.dir/build.make:93: CMakeFiles/LSiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/LSiMBA++.dir/all] Error 2
make[2]: *** [CMakeFiles/SiMBAPass.dir/build.make:121: CMakeFiles/SiMBAPass.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1246: CMakeFiles/SiMBAPass.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
