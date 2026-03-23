From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.cirq-core: fix build
Date: Mon, 23 Mar 2026 23:04:47 +0000
Message-ID: <502527.c4114279132@nixpkgs.nixlore.dev>
In-Reply-To: <502527@nixpkgs.nixlore.dev>
References: <502527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502527#issuecomment-4114279132
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502527`
Commit: [`81905444163afcc413ad7cca5c33f8f8ddfdccec`](https://github.com/NixOS/nixpkgs/commit/81905444163afcc413ad7cca5c33f8f8ddfdccec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81905444163afcc413ad7cca5c33f8f8ddfdccec..pull/502527/head))
Merge: [`1cbc91ca5eb690ae2fd84aacf2a0b1cab4675aef`](https://github.com/NixOS/nixpkgs/commit/1cbc91ca5eb690ae2fd84aacf2a0b1cab4675aef)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23462495558

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- python313Packages.cirq
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.cirq.dist
- python313Packages.stim
- python313Packages.stim.dist
- python314Packages.cirq
- python314Packages.cirq-aqt
- python314Packages.cirq-aqt.dist
- python314Packages.cirq-core
- python314Packages.cirq-core.dist
- python314Packages.cirq-google
- python314Packages.cirq-google.dist
- python314Packages.cirq-ionq
- python314Packages.cirq-ionq.dist
- python314Packages.cirq-pasqal
- python314Packages.cirq-pasqal.dist
- python314Packages.cirq-web
- python314Packages.cirq-web.dist
- python314Packages.cirq.dist
- python314Packages.stim
- python314Packages.stim.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- python313Packages.cirq
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.cirq.dist
- python313Packages.stim
- python313Packages.stim.dist
- python314Packages.cirq
- python314Packages.cirq-aqt
- python314Packages.cirq-aqt.dist
- python314Packages.cirq-core
- python314Packages.cirq-core.dist
- python314Packages.cirq-google
- python314Packages.cirq-google.dist
- python314Packages.cirq-ionq
- python314Packages.cirq-ionq.dist
- python314Packages.cirq-pasqal
- python314Packages.cirq-pasqal.dist
- python314Packages.cirq-web
- python314Packages.cirq-web.dist
- python314Packages.cirq.dist
- python314Packages.stim
- python314Packages.stim.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq.dist
- python314Packages.cirq
- python314Packages.cirq-google
- python314Packages.cirq-google.dist
- python314Packages.cirq.dist

  :white_check_mark: 24 packages built:

- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.stim
- python313Packages.stim.dist
- python314Packages.cirq-aqt
- python314Packages.cirq-aqt.dist
- python314Packages.cirq-core
- python314Packages.cirq-core.dist
- python314Packages.cirq-ionq
- python314Packages.cirq-ionq.dist
- python314Packages.cirq-pasqal
- python314Packages.cirq-pasqal.dist
- python314Packages.cirq-web
- python314Packages.cirq-web.dist
- python314Packages.stim
- python314Packages.stim.dist

---

Error logs: `x86_64-darwin`

python313Packages.cirq-google
<pre>    if value != NOT_FOUND:

cirq-google/cirq_google/experimental/ops/coupler_pulse_test.py: 2 warnings
cirq-google/cirq_google/ops/sycamore_gate_test.py: 18 warnings
cirq-google/cirq_google/ops/willow_gate_test.py: 6 warnings
  /nix/store/hvgr34c32hjmbivpygl6i9g5bp0wn9d2-python3.13-cirq-core-1.6.1/lib/python3.13/site-packages/cirq/testing/consistent_qasm.py:33: UserWarning: Skipped assert_qasm_is_consistent_with_unitary because qiskit isn&#x27;t installed to verify against.
    warnings.warn(

../../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-10995-944834408/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-10995-944834408/source/pytest-cache-files-7z4mnpw9&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-10995-944834408/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-10995-944834408/source/pytest-cache-files-2jgaepsf&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cirq_google/experimental/analog_experiments/analog_trajectory_util_test.py::test_analog_traj_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 1 failed, 984 passed, 2 skipped, 453 warnings in 39.32s ============</pre>

python314Packages.cirq-google
<pre>    if value != NOT_FOUND:

cirq-google/cirq_google/experimental/ops/coupler_pulse_test.py: 2 warnings
cirq-google/cirq_google/ops/sycamore_gate_test.py: 18 warnings
cirq-google/cirq_google/ops/willow_gate_test.py: 6 warnings
  /nix/store/z8i56i76iirrjaczv7sfpsy6m5jbql5m-python3.14-cirq-core-1.6.1/lib/python3.14/site-packages/cirq/testing/consistent_qasm.py:33: UserWarning: Skipped assert_qasm_is_consistent_with_unitary because qiskit isn&#x27;t installed to verify against.
    warnings.warn(

../../../../store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475
  /nix/store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/build/nix-10995-944834414/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/nix/build/nix-10995-944834414/source/pytest-cache-files-v_bdg3hc&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429
  /nix/store/vf6vq8k9k4bd5chycmd0y0gnxy0sf48j-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/build/nix-10995-944834414/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/nix/build/nix-10995-944834414/source/pytest-cache-files-0fakontr&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cirq_google/experimental/analog_experiments/analog_trajectory_util_test.py::test_analog_traj_plot - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 1 failed, 984 passed, 2 skipped, 453 warnings in 32.64s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq.dist
- python314Packages.cirq
- python314Packages.cirq-google
- python314Packages.cirq-google.dist
- python314Packages.cirq.dist

  :white_check_mark: 24 packages built:

- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.stim
- python313Packages.stim.dist
- python314Packages.cirq-aqt
- python314Packages.cirq-aqt.dist
- python314Packages.cirq-core
- python314Packages.cirq-core.dist
- python314Packages.cirq-ionq
- python314Packages.cirq-ionq.dist
- python314Packages.cirq-pasqal
- python314Packages.cirq-pasqal.dist
- python314Packages.cirq-web
- python314Packages.cirq-web.dist
- python314Packages.stim
- python314Packages.stim.dist

---

Error logs: `aarch64-darwin`

python313Packages.cirq-google
<pre>  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: google._upb._message, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, tunits_core, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, PIL._imaging, kiwisolver._cext, cython.cimports.libc.math, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, charset_normalizer.md, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, grpc._cython.cygrpc, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._batched_linalg, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy._lib._uarray._uarray, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation_cy, scipy.spatial.transform._rigid_transform_cy, scipy.optimize._direct, requests.packages.charset_normalizer.md, requests.packages.chardet.md, matplotlib.backends._macosx (total: 111)
/nix/store/hq4mfaanf62gjmsxys44jcsd79v8905a-pytest-check-hook/nix-support/setup-hook: line 23: 25914 Abort trap: 6              /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.cirq-google
<pre>  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance _aquaAppearance]+0x3c [0x193d4d170]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance appearanceNamed:]+0x20 [0x193d2bc14]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSSystemAppearanceProxy init]+0x7c [0x193d2b264]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at __38+[NSSystemAppearanceProxy systemProxy]_block_invoke+0x18 [0x193d2b1d8]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_client_callout+0x10 [0x18fbb585c]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_once_callout+0x20 [0x18fb9ea28]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSSystemAppearanceProxy systemProxy]+0x3c [0x193d2b1b4]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications]+0x20 [0x193d2b144]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication init]+0x38c [0x193d28d9c]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSApplication sharedApplication]+0x80 [0x193d28844]
  Binary file &quot;/nix/store/glndxxhzvv2lryqkd61xrva3fl4i6pyv-python3.14-matplotlib-3.10.8/lib/python3.14/site-packages/matplotlib/backends/_macosx.cpython-314-darwin.so&quot;, at FigureCanvas_new+0x3c [0x11703abc8]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at type_call+0x54 [0x100f3eae8]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x100e83d7c]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x213c [0x1010166e0]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x101014328]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at method_vectorcall+0xb4 [0x100e886f4]
  &lt;truncated rest of calls&gt;

Extension modules: google._upb._message, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, tunits_core, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, PIL._imaging, kiwisolver._cext, cython.cimports.libc.math, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, charset_normalizer.md, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, grpc._cython.cygrpc, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._batched_linalg, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy._lib._uarray._uarray, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation_cy, scipy.spatial.transform._rigid_transform_cy, scipy.optimize._direct, requests.packages.charset_normalizer.md, requests.packages.chardet.md, matplotlib.backends._macosx (total: 111)
/nix/store/2076k85sq2lszg035hpsiaxvfl6rwdj4-pytest-check-hook/nix-support/setup-hook: line 23: 28277 Abort trap: 6              /nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
