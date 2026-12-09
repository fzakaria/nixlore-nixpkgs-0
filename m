From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: cleanup, fix CUDA build
Date: Wed, 09 Dec 2026 09:01:21 +0000
Message-ID: <599626.c7545863043@nixpkgs.nixlore.dev>
In-Reply-To: <599626@nixpkgs.nixlore.dev>
References: <599626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599626#issuecomment-7545863043
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599626`
Commit: `89e29222de8c38e50e7c800fe79ac1d4d8e6fc24`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- sage
- sageWithDoc

  ✅ 26 packages built:

- python313Packages.cvxopt
- python313Packages.control
- python313Packages.picos
- python313Packages.cvxpy
- python314Packages.control
- python313Packages.osqp
- python313Packages.qutip
- python314Packages.cvxopt
- python314Packages.qutip
- python314Packages.pepit
- python314Packages.qpsolvers
- python313Packages.qpsolvers
- python313Packages.jaxopt
- python313Packages.pepit
- python314Packages.picos
- python314Packages.cvxpy
- python314Packages.osqp
- python313Packages.mim-solvers
- python314Packages.mim-solvers
- python313Packages.evosax
- python314Packages.brax
- python313Packages.brax
- python314Packages.jaxopt
- python314Packages.scikit-survival
- python313Packages.scikit-survival
- python314Packages.evosax

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.brax
- python313Packages.evosax

  ✅ 24 packages built:

- python314Packages.cvxopt
- python313Packages.cvxopt
- python313Packages.picos
- python314Packages.control
- python313Packages.control
- python314Packages.cvxpy
- python313Packages.cvxpy
- python313Packages.osqp
- python313Packages.pepit
- python313Packages.qpsolvers
- python313Packages.jaxopt
- python313Packages.scikit-survival
- python314Packages.osqp
- python314Packages.picos
- python314Packages.brax
- python314Packages.evosax
- python314Packages.scikit-survival
- python313Packages.mim-solvers
- python314Packages.qpsolvers
- python314Packages.mim-solvers
- python314Packages.pepit
- sage
- sageWithDoc
- python314Packages.jaxopt

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.control
- python314Packages.control
- sage
- sageWithDoc

  ✅ 18 packages built:

- python313Packages.cvxopt
- python313Packages.picos
- python313Packages.cvxpy
- python314Packages.cvxopt
- python313Packages.qpsolvers
- python314Packages.picos
- python313Packages.osqp
- python314Packages.osqp
- python314Packages.qpsolvers
- python313Packages.mim-solvers
- python313Packages.pepit
- python314Packages.pepit
- python313Packages.jaxopt
- python314Packages.cvxpy
- python314Packages.scikit-survival
- python314Packages.mim-solvers
- python313Packages.scikit-survival
- python314Packages.jaxopt

---

python313Packages.control
<pre>  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 1035 in genitems
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 869 in perform_collect
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 394 in pytest_collection
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 383 in _main
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 330 in wrap_session
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 377 in pytest_cmdline_main
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/w6jjczd740n2aq7rwpdp666snfwvyf1s-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 229 in _main
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 253 in _console_main
  File &quot;/nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 203 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg._batched_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._internal_matfuncs, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg.cython_lapack, scipy.linalg._decomp_update, PIL._imaging, kiwisolver._cext, scipy.signal._sigtools, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy._lib._uarray._uarray, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.spatial._ckdtree, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial.transform._rotation_cy, scipy.spatial.transform._rigid_transform_cy, scipy.interpolate._fitpack, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.ndimage._nd_image, scipy.ndimage._rank_filter_1d, _ni_label, scipy.ndimage._ni_label, scipy.signal._sosfilt, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy.stats._ansari_swilk_statistics, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._rcont.rcont, scipy.stats._qmvnt_cy, scipy.signal._peak_finding_utils, cvxopt.base, cvxopt.blas, cvxopt.lapack, matplotlib.backends._macosx (total: 102)
/nix/store/83hkprgfvvrbqx373aqwq3xj2zrwjfwq-pytest-check-hook/nix-support/setup-hook: line 23: 72690 Abort trap: 6              /nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.control
<pre>  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance _aquaAppearance]+0x3c [0x1a2507170]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSAppearance appearanceNamed:]+0x20 [0x1a24e5c14]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSSystemAppearanceProxy init]+0x7c [0x1a24e5264]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at __38+[NSSystemAppearanceProxy systemProxy]_block_invoke+0x18 [0x1a24e51d8]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_client_callout+0x10 [0x19e36985c]
  Binary file &quot;/usr/lib/system/libdispatch.dylib&quot;, at _dispatch_once_callout+0x20 [0x19e352a28]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSSystemAppearanceProxy systemProxy]+0x3c [0x1a24e51b4]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications]+0x20 [0x1a24e5144]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at -[NSApplication init]+0x38c [0x1a24e2d9c]
  Binary file &quot;/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit&quot;, at +[NSApplication sharedApplication]+0x80 [0x1a24e2844]
  Binary file &quot;/nix/store/ykpn4khglsqyw15p49zhs3xaq0wfk6sa-python3.14-matplotlib-3.11.2/lib/python3.14/site-packages/matplotlib/backends/_macosx.cpython-314-darwin.so&quot;, at FigureCanvas_new+0x44 [0x10ed3db4c]
  Binary file &quot;/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/libpython3.14.dylib&quot;, at type_call+0x54 [0x1034d4850]
  Binary file &quot;/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x103413660]
  Binary file &quot;/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x21b4 [0x1035aee60]
  Binary file &quot;/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x1035ac994]
  Binary file &quot;/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallPrepend+0xa8 [0x103415bc4]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg._batched_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._internal_matfuncs, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg.cython_lapack, scipy.linalg._decomp_update, PIL._imaging, kiwisolver._cext, scipy.signal._sigtools, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy._lib._uarray._uarray, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.spatial._ckdtree, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial.transform._rotation_cy, scipy.spatial.transform._rigid_transform_cy, scipy.interpolate._fitpack, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.ndimage._nd_image, scipy.ndimage._rank_filter_1d, _ni_label, scipy.ndimage._ni_label, scipy.signal._sosfilt, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy.stats._ansari_swilk_statistics, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._rcont.rcont, scipy.stats._qmvnt_cy, scipy.signal._peak_finding_utils, cvxopt.base, cvxopt.blas, cvxopt.lapack, matplotlib.backends._macosx (total: 102)
/nix/store/5p1vnifnfj5wpciyprgwjvqd3n8kv13n-pytest-check-hook/nix-support/setup-hook: line 23: 82459 Abort trap: 6              /nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
