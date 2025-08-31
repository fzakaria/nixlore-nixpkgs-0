From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.boost-histogram: fix build, more checks
Date: Sun, 31 Aug 2025 09:59:52 +0000
Message-ID: <438836.c3240009724@nixpkgs.nixlore.dev>
In-Reply-To: <438836@nixpkgs.nixlore.dev>
References: <438836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438836#issuecomment-3240009724
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures are unrelated as far as I can tell.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438836`
Commit: [`fff3dacf2dc25bd91817550aef82a85aeb634ea0`](https://github.com/NixOS/nixpkgs/commit/fff3dacf2dc25bd91817550aef82a85aeb634ea0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fff3dacf2dc25bd91817550aef82a85aeb634ea0..pull/438836/head))
Merge: [`742f72d619edcfbfbec9b732e2f64997b338a20b`](https://github.com/NixOS/nixpkgs/commit/742f72d619edcfbfbec9b732e2f64997b338a20b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/17355154909

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.hist
- python312Packages.hist.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.hist
- python313Packages.hist.dist

---

Error logs: `x86_64-linux`

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.mplhep
<pre>configfile: pyproject.toml
plugins: mock-3.14.1, mpl-0.17.0
collecting ...
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.55s ===============================</pre>

python313Packages.mplhep
<pre>configfile: pyproject.toml
plugins: mock-3.14.1, mpl-0.17.0
collecting ...
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.51s ===============================</pre>

---
### `aarch64-linux`

  :x: 24 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.hist
- python312Packages.hist.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.hist
- python313Packages.hist.dist

---

Error logs: `aarch64-linux`

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.mplhep
<pre>configfile: pyproject.toml
plugins: mock-3.14.1, mpl-0.17.0
collecting ...
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.48s ===============================</pre>

python313Packages.mplhep
<pre>configfile: pyproject.toml
plugins: mock-3.14.1, mpl-0.17.0
collecting ...
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/build/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.42s ===============================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.hist
- python312Packages.hist.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.hist
- python313Packages.hist.dist

---

Error logs: `x86_64-darwin`

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.mplhep
<pre>collecting ...
collecting 66 items
collecting 113 items / 1 error
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/nix/build/nix-build-python3.12-mplhep-0.4.0.drv-6552-3348345709/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 2.74s ===============================</pre>

python313Packages.mplhep
<pre>collecting ...
collecting 66 items
collecting 113 items / 1 error
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/nix/build/nix-build-python3.13-mplhep-0.4.0.drv-6552-3348345713/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 3.14s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 8 packages built:

- python312Packages.boost-histogram
- python312Packages.boost-histogram.dist
- python312Packages.hist
- python312Packages.hist.dist
- python313Packages.boost-histogram
- python313Packages.boost-histogram.dist
- python313Packages.hist
- python313Packages.hist.dist

---

Error logs: `aarch64-darwin`

python312Packages.dask-awkward
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2025.5.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dask_awkward-2025.5.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
  - dask&lt;2025.4.0,&gt;=2023.04.0 not satisfied by version 2025.7.0</pre>

python312Packages.mplhep
<pre>collecting ...
collecting 66 items
collecting 113 items / 1 error
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/nix/build/nix-build-python3.12-mplhep-0.4.0.drv-5458-866644934/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.92s ===============================</pre>

python313Packages.mplhep
<pre>collecting ...
collecting 66 items
collecting 113 items / 1 error
collected 159 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_inputs.py _____________________
ImportError while importing test module &#x27;/nix/build/nix-build-python3.13-mplhep-0.4.0.drv-5458-866644936/source/tests/test_inputs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_inputs.py:14: in &lt;module&gt;
    import uproot4
E   ModuleNotFoundError: No module named &#x27;uproot4&#x27;
=========================== short test summary info ============================
ERROR tests/test_inputs.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.39s ===============================</pre>
