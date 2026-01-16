From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.bambi: 0.16.0 -> 0.17.2
Date: Fri, 16 Jan 2026 18:05:53 +0000
Message-ID: <480728.c3761209441@nixpkgs.nixlore.dev>
In-Reply-To: <480728@nixpkgs.nixlore.dev>
References: <480728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480728#issuecomment-3761209441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480728`
Commit: `249d0cb33e8815231514753ad7890b453a101674`

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-base.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz-stats
- python313Packages.arviz-stats.dist
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.formulae
- python313Packages.formulae.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python314Packages.arviz-base
- python314Packages.arviz-base.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.arviz-stats
- python314Packages.arviz-stats.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-base.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz-stats
- python313Packages.arviz-stats.dist
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.formulae
- python313Packages.formulae.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python314Packages.arviz-base
- python314Packages.arviz-base.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.arviz-stats
- python314Packages.arviz-stats.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist

  :white_check_mark: 22 packages built:

- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-base.dist
- python313Packages.arviz-stats
- python313Packages.arviz-stats.dist
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.formulae
- python313Packages.formulae.dist
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-base.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.arviz-stats
- python314Packages.arviz-stats.dist
- python314Packages.arviz.dist
- python314Packages.corner
- python314Packages.corner.dist
- python314Packages.formulae
- python314Packages.formulae.dist

---

Error logs: `aarch64-darwin`

python313Packages.arviz-plots
<pre>  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/aak54m13ykh1d7904qja5p2bx9723zlh-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/8nzrba003xq0pw25d6vm9154nfn5xm7c-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, scipy._lib._ccallback_c, scipy.sparse._sparsetools, _csparsetools, _cyutility, scipy._cyutility, scipy.sparse._csparsetools, scipy.io.matlab._mio_utils, scipy.io.matlab._streams, scipy.io.matlab._mio5_utils, PIL._imaging, kiwisolver._cext, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.spatial._ckdtree, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation, scipy.spatial.transform._rigid_transform, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.linalg._propack._spropack, scipy.sparse.linalg._propack._dpropack, scipy.sparse.linalg._propack._cpropack, scipy.sparse.linalg._propack._zpropack, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy._lib._uarray._uarray, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.interpolate._fitpack, scipy.interpolate._dfitpack, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._stats_pythran, scipy.stats._levy_stable.levyst, scipy.stats._ansari_swilk_statistics, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._rcont.rcont, scipy.stats._qmvnt_cy, scipy.ndimage._nd_image, scipy.ndimage._rank_filter_1d, _ni_label, scipy.ndimage._ni_label, scipy.signal._sigtools, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.signal._sosfilt, scipy.signal._peak_finding_utils, scipy.fftpack.convolve, yaml._yaml, markupsafe._speedups, h5py._errors, h5py.defs, h5py._objects, h5py.h5, h5py.utils, h5py.h5t, h5py.h5s, h5py.h5ac, h5py.h5p, h5py.h5r, h5py._npystrings, h5py._proxy, h5py._conv, h5py.h5z, h5py.h5a, h5py.h5d, h5py.h5ds, h5py.h5g, h5py.h5i, h5py.h5o, h5py.h5f, h5py.h5fd, h5py.h5pl, h5py.h5l, h5py._selector, matplotlib.backends._macosx (total: 176)
/nix/store/s95hf4cvr2q48avyx6cd8vzglxi5g298-pytest-check-hook/nix-support/setup-hook: line 23:  1355 Abort trap: 6              /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
