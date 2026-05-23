From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monosat: fix build with cython 3.1
Date: Sat, 23 May 2026 17:21:24 +0000
Message-ID: <523408.c4526058658@nixpkgs.nixlore.dev>
In-Reply-To: <523408@nixpkgs.nixlore.dev>
References: <523408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523408#issuecomment-4526058658
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523408`
Commit: [`50779b6ae83f3e0cd317a28f4ef38f83d0a04750`](https://github.com/NixOS/nixpkgs/commit/50779b6ae83f3e0cd317a28f4ef38f83d0a04750) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50779b6ae83f3e0cd317a28f4ef38f83d0a04750..pull/523408/head))
Merge: [`0dd7ac2500a4cfb941d89136222463d18425ead6`](https://github.com/NixOS/nixpkgs/commit/0dd7ac2500a4cfb941d89136222463d18425ead6)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26338768304

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.monosat
- python313Packages.monosat.dist
- python314Packages.monosat
- python314Packages.monosat.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.monosat
- python313Packages.monosat.dist
- python314Packages.monosat
- python314Packages.monosat.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.monosat
- python313Packages.monosat.dist
- python314Packages.monosat
- python314Packages.monosat.dist

---

Error logs: `x86_64-darwin`

python313Packages.monosat
<pre>  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 118 in pytest_runtest_protocol
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/kqv48vavpi5kjgcgh6xg9c3iz95h2vv8-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main
/nix/store/9s3chbv8g8jn6dj0m0ghhbmbbfagnzjv-pytest-check-hook/nix-support/setup-hook: line 23: 17480 Illegal instruction: 4     /nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.monosat
<pre>  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Current thread&#x27;s C stack trace (most recent call first):
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at _Py_DumpStack+0x7e [0x10ddd520e]
  Binary file &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/libpython3.14.dylib&quot;, at faulthandler_fatal_error+0x453 [0x10ddef523]
  Binary file &quot;/usr/lib/system/libsystem_platform.dylib&quot;, at _sigtramp+0x1d [0x7ff801f5f31d]
  Binary file &#x27;&lt;unknown&gt;&#x27; [0x0]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat13ReachDetectorIxN3dgl12DynamicGraphIxEEE9propagateERNS_3vecINS_3LitEEE+0x295 [0x111aa20d5]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat17GraphTheorySolverIxE15propagateTheoryERNS_3vecINS_3LitEEEb+0x3e0 [0x11181c340]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat6Solver21propagateTheorySolverEiRjRNS_3vecINS_3LitEEE+0x87 [0x11185e6b7]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat6Solver9propagateEb+0x411 [0x111859971]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat6Solver8simplifyEv+0x57 [0x11185f827]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat10SimpSolver9eliminateEb+0x11d [0x111c52fdd]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat10SimpSolver6solve_Ebb+0x157 [0x111c52cb7]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _ZN7Monosat18optimize_and_solveERNS_10SimpSolverERKNS_3vecINS_3LitEEERKNS2_INS_9ObjectiveEEEbRb+0x1240 [0x1118523a0]
  Binary file &quot;/nix/build/nix-15208-2328715597/source/src/monosat/api/python/monosat/libmonosat.dylib&quot;, at _Z6_solvePN7Monosat10SimpSolverEPii+0x28c [0x1117a570c]
  Binary file &quot;/nix/store/7vqiqcnylavl3g3p8xlpvcfhmgz753bx-libffi-40/lib/libffi.7.dylib&quot;, at ffi_call_unix64+0x52 [0x10f906e62]
  Binary file &#x27;&lt;unknown&gt;&#x27; [0x30b1bb810]
/nix/store/r27f0ajchi14h14cx075yshv2g62pjfg-pytest-check-hook/nix-support/setup-hook: line 23: 17481 Illegal instruction: 4     /nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.monosat
- python313Packages.monosat.dist
- python314Packages.monosat
- python314Packages.monosat.dist

---

Error logs: `aarch64-darwin`

python313Packages.monosat
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: monosat monosat.monosat_p
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_assertAtMostOne\)\ and\ not\ \(test_assertEqual\)
============================= test session starts ==============================
platform darwin -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/build/nix-5046-2052870809/source/src/monosat/api/python
collecting ...
collected 47 items / 2 deselected / 45 selected

tests/test_graph.py ......./nix/store/s27rmz52h7m2lamw3gp1iykmnc44zqyv-pytest-check-hook/nix-support/setup-hook: line 23:  5895 Trace/BPT trap: 5          /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.monosat
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: monosat monosat.monosat_p
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_assertAtMostOne\)\ and\ not\ \(test_assertEqual\)
============================= test session starts ==============================
platform darwin -- Python 3.14.4, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/build/nix-5046-2052870810/source/src/monosat/api/python
collecting ...
collected 47 items / 2 deselected / 45 selected

tests/test_graph.py ......./nix/store/qk23jn8xsncnnd5vp0fq64lc5w9dqhra-pytest-check-hook/nix-support/setup-hook: line 23:  5905 Trace/BPT trap: 5          /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
