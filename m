From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.binaryornot: migrate to pyproject
Date: Tue, 09 Jun 2026 21:15:09 +0000
Message-ID: <528735.c4664108806@nixpkgs.nixlore.dev>
In-Reply-To: <528735@nixpkgs.nixlore.dev>
References: <528735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528735#issuecomment-4664108806
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528735`
Commit: `52991c2d160d8d12821bcf3b8418f11b73706064`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python314Packages.atopile
- python314Packages.atopile.dist
- shrinkray
- shrinkray.dist

  :white_check_mark: 82 packages built:

- amberol
- aws-sam-cli
- aws-sam-cli.dist
- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- clickable
- clickable.dist
- cookiecutter (python313Packages.cookiecutter)
- cookiecutter.dist (python313Packages.cookiecutter.dist)
- cruft
- cruft.dist
- dpt-rp1-py
- dpt-rp1-py.dist
- nb-cli
- nb-cli.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.binaryornot
- python313Packages.binaryornot.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyscaffoldext-cookiecutter
- python313Packages.pyscaffoldext-cookiecutter.dist
- reuse (python313Packages.reuse)
- reuse.dist (python313Packages.reuse.dist)
- reuse.doc (python313Packages.reuse.doc)
- reuse.man (python313Packages.reuse.man)
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python313Packages.typecode
- python313Packages.typecode.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.binaryornot
- python314Packages.binaryornot.dist
- python314Packages.cookiecutter
- python314Packages.cookiecutter.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.extractcode
- python314Packages.extractcode.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyscaffoldext-cookiecutter
- python314Packages.pyscaffoldext-cookiecutter.dist
- python314Packages.reuse
- python314Packages.reuse.dist
- python314Packages.reuse.doc
- python314Packages.reuse.man
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- python314Packages.typecode
- python314Packages.typecode.dist
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-linux`

atopile
<pre>
test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/vxir2djb4zn6z1s221bpcpw72q4aj66w-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_loooooong_chain - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_parser_netlist - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/core/performance/test_performance_mifs.py::test_performance_mifs_connect_check[I2C] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 4 failed, 1341 passed, 26 skipped, 21 xfailed, 4 warnings in 225.60s (0:03:45) =</pre>

python314Packages.atopile
<pre>  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 1e-12 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -1e-12 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1801: HypothesisDeprecationWarning: 0.1 cannot be exactly represented as a decimal with places=12
    min_value = _as_finite_decimal(min_value, &quot;min_value&quot;, allow_infinity, places)

test/core/solver/test_literal_folding.py::test_discover_literal_folding
  /nix/store/i21lsh55ihmzihfj8pfk4gqnb4y9jj2m-python3.14-hypothesis-6.151.10/lib/python3.14/site-packages/hypothesis/strategies/_internal/core.py:1802: HypothesisDeprecationWarning: -0.1 cannot be exactly represented as a decimal with places=12
    max_value = _as_finite_decimal(max_value, &quot;max_value&quot;, allow_infinity, places)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_loooooong_chain - Failed: Timeout (&gt;10.0s) from pytest-timeout.
FAILED test/libs/kicad/test_fileformats.py::test_dump_load_equality[C_kicad_netlist_file-path2] - Failed: Timeout (&gt;10.0s) from pytest-timeout.
= 2 failed, 1343 passed, 26 skipped, 21 xfailed, 4 warnings in 199.38s (0:03:19) =</pre>

shrinkray
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1262, in _find_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1556, in find_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1530, in _get_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1657, in find_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 133, in _path_join
KeyboardInterrupt
=============================== warnings summary ===============================
tests/test_main.py::test_tui_terminal_interaction_quit_during_reduction
  /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=345) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

tests/test_subprocess_worker.py::test_worker_main_module_entry_point
  &lt;frozen runpy&gt;:128: RuntimeWarning: &#x27;shrinkray.subprocess.worker&#x27; found in sys.modules after import of package &#x27;shrinkray.subprocess&#x27;, but prior to execution of &#x27;shrinkray.subprocess.worker&#x27;; this may result in unpredictable behaviour

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
12 snapshots passed.
=========================== short test summary info ============================
FAILED tests/test_process.py::test_interrupt_wait_and_kill_handles_fast_exit_after_sigint - AssertionError(&quot;assert 1 == 0\n +  where 1 = &lt;trio.Process [&#x27;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13&#x27;, &#x27;-c&#x27;, &#x27;import signal, time; signal.signal(signal.SIGINT, lambda *a: exit(0)); time.sleep(100)&#x27;]: exited with status 1&gt;.returncode&quot;) [single exception in ExceptionGroup]
= 1 failed, 1518 passed, 2 skipped, 4 deselected, 2 warnings in 881.77s (0:14:41) =</pre>
