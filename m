From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Mon, 05 Jan 2026 22:36:46 +0000
Message-ID: <477297.c3712325141@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3712325141
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477297`
Commit: `818ad502f4a62fc16c5fb3efa6ee496ca191d617`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 13 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- cmake-language-server
- cmake-language-server.dist
- nginx-language-server
- nginx-language-server.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- systemd-language-server
- systemd-language-server.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

atopile
<pre>  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/4kapcnqd68677nfyqzkdyszxlqzp1bz8-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - ExceptionGroup: Hypothesis found 2 distinct failures. (2 sub-exceptions)
ERROR test/test_lsp_completion.py
= 1 failed, 1309 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 93.04s (0:01:33) =</pre>

cmake-language-server
<pre>Rewriting #!/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 to #!/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11
wrapping `/nix/store/12fcznly66dnrq1s85xsbzqh1sxrbq1j-cmake-language-server-0.1.11/bin/cmake-language-server&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.1.11 in the output of the command /nix/store/12fcznly66dnrq1s85xsbzqh1sxrbq1j-cmake-language-server-0.1.11/bin/cmake-language-server --version
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.cmake-language-server-wrapped&quot;, line 6, in &lt;module&gt;
    from cmake_language_server.server import main
  File &quot;{{storeDir}}/lib/python3.13/site-packages/cmake_language_server/server.py&quot;, line 34, in &lt;module&gt;
    from pygls.server import LanguageServer
ImportError: cannot import name &#x27;LanguageServer&#x27; from &#x27;pygls.server&#x27; ({{storeDir}}/lib/python3.13/site-packages/pygls/server.py)
Did not find version 0.1.11 in the output of the command /nix/store/12fcznly66dnrq1s85xsbzqh1sxrbq1j-cmake-language-server-0.1.11/bin/cmake-language-server --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.cmake-language-server-wrapped&quot;, line 6, in &lt;module&gt;
    from cmake_language_server.server import main
  File &quot;{{storeDir}}/lib/python3.13/site-packages/cmake_language_server/server.py&quot;, line 34, in &lt;module&gt;
    from pygls.server import LanguageServer
ImportError: cannot import name &#x27;LanguageServer&#x27; from &#x27;pygls.server&#x27; ({{storeDir}}/lib/python3.13/site-packages/pygls/server.py)</pre>

nginx-language-server
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nginx_language_server-0.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nginx_language_server-0.9.0...OK
Repacking wheel as ./nginx_language_server-0.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nginx_language_server-0.9.0-py3-none-any.whl
  - pygls&lt;2.0.0,&gt;=1.3.1 not satisfied by version 2.0.0</pre>

python314Packages.atopile
<pre>    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1776: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_can_evaluate_literals
  /nix/store/sns1drfdykbcz3rsyrl0lqpq6wz527z4-python3.14-hypothesis-6.145.1/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1777: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/core/solver/test_literal_folding.py::test_can_evaluate_literals - hypothesis.errors.FlakyStrategyDefinition: Inconsistent data generation! Data generation behaved differently between different runs. Is your data generation depending on external state?
ERROR test/test_lsp_completion.py
= 2 failed, 1308 passed, 26 skipped, 21 xfailed, 4 warnings, 1 error in 72.69s (0:01:12) =</pre>

systemd-language-server
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built systemd_language_server-0.3.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/systemd_language_server-0.3.5...OK
Repacking wheel as ./systemd_language_server-0.3.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for systemd_language_server-0.3.5-py3-none-any.whl
  - pygls&lt;2.0,&gt;=1.3 not satisfied by version 2.0.0</pre>

vectorcode
<pre>configfile: pyproject.toml
plugins: anyio-4.12.0, asyncio-1.3.0, hypothesis-6.145.1
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 242 items / 1 error / 17 deselected / 225 selected

==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_lsp.py ______________________
ImportError while importing test module &#x27;/build/source/tests/test_lsp.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_lsp.py:8: in &lt;module&gt;
    from pygls.server import LanguageServer
E   ImportError: cannot import name &#x27;LanguageServer&#x27; from &#x27;pygls.server&#x27; (/nix/store/dk2wpvjcr38v7rwgh1y1l9vykdndbwlm-python3.13-pygls-2.0.0/lib/python3.13/site-packages/pygls/server.py)
=========================== short test summary info ============================
ERROR tests/test_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 17 deselected, 1 error in 5.40s ========================</pre>
