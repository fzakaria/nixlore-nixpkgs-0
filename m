From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lctime: init at 0.0.26
Date: Wed, 27 Aug 2025 07:29:10 +0000
Message-ID: <437210.c3227102477@nixpkgs.nixlore.dev>
In-Reply-To: <437210@nixpkgs.nixlore.dev>
References: <437210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437210#issuecomment-3227102477
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437210`
Commit: [`e9c64931e8022f6ec5d217aed6d6f8e5465ad69a`](https://github.com/NixOS/nixpkgs/commit/e9c64931e8022f6ec5d217aed6d6f8e5465ad69a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9c64931e8022f6ec5d217aed6d6f8e5465ad69a..pull/437210/head))
Merge: [`1f327087dd3d97fdf5c4b9aacefcb05c9b50387e`](https://github.com/NixOS/nixpkgs/commit/1f327087dd3d97fdf5c4b9aacefcb05c9b50387e)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17260009234

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- lctime
- lctime.dist
- python312Packages.liberty-parser
- python312Packages.liberty-parser.dist

  :white_check_mark: 2 packages built:

- python313Packages.liberty-parser
- python313Packages.liberty-parser.dist

---

Error logs: `x86_64-darwin`

lctime
<pre>  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, scipy._lib._ccallback_c, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, charset_normalizer.md, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, _cyutility, scipy._cyutility, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.interpolate._fitpack, scipy.interpolate._dfitpack, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.linalg._propack._spropack, scipy.sparse.linalg._propack._dpropack, scipy.sparse.linalg._propack._cpropack, scipy.sparse.linalg._propack._zpropack, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._slsqplib, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy._lib._uarray._uarray, scipy.linalg._decomp_interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._hausdorff, scipy.spatial._distance_wrap, scipy.spatial.transform._rotation, scipy.spatial.transform._rigid_transform, scipy.optimize._direct, scipy.interpolate._dierckx, scipy.interpolate._ppoly, scipy.interpolate._interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, regex._regex, _cffi_backend, yaml._yaml, PIL._imaging, kiwisolver._cext, psutil._psutil_osx, psutil._psutil_posix, lz4._version, lz4.frame._frame, matplotlib.backends._macosx (total: 81)
/nix/store/p4bmhhd41hp01x5b4g8kv78c90lcpmf9-pytest-check-hook/nix-support/setup-hook: line 23:  8759 Illegal instruction: 4     /nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.liberty-parser
<pre>__________________________ test_parse_liberty_freepdk __________________________

    def test_parse_liberty_freepdk():
        import os.path
        lib_file = os.path.join(os.path.dirname(__file__), &#x27;../../test_data/gscl45nm.lib&#x27;)

        data = open(lib_file).read()

        library = parse_liberty(data)
        assert isinstance(library, Group)

        library_str = str(library)
&gt;       open(&#x27;/tmp/lib.lib&#x27;, &#x27;w&#x27;).write(library_str)
        ^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/lib.lib&#x27;

src/liberty/parser.py:460: PermissionError
=========================== short test summary info ============================
FAILED src/liberty/parser.py::test_parse_liberty_freepdk - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/lib.lib&#x27;
========================= 1 failed, 45 passed in 1.69s =========================</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- lctime
- lctime.dist
- python312Packages.liberty-parser
- python312Packages.liberty-parser.dist

  :white_check_mark: 2 packages built:

- python313Packages.liberty-parser
- python313Packages.liberty-parser.dist

---

Error logs: `aarch64-darwin`

lctime
<pre>src/lctime/characterization/piece_wise_linear.py::test_pulse_wave PASSED [ 22%]
src/lctime/characterization/piece_wise_linear.py::test_pulse_wave_negative PASSED [ 23%]
src/lctime/characterization/piece_wise_linear.py::test_pulse_wave_positive PASSED [ 24%]
src/lctime/characterization/piece_wise_linear.py::test_bitsequence_to_piece_wise_linear PASSED [ 25%]
src/lctime/characterization/leakage_power.py::test_step_wave PASSED      [ 27%]
src/lctime/characterization/leakage_power.py::test_step_wave_addition PASSED [ 28%]
src/lctime/characterization/leakage_power.py::test_piece_wise_linear PASSED [ 29%]
src/lctime/characterization/leakage_power.py::test_pulse_wave PASSED     [ 30%]
src/lctime/characterization/leakage_power.py::test_pulse_wave_negative PASSED [ 31%]
src/lctime/characterization/leakage_power.py::test_pulse_wave_positive PASSED [ 32%]
src/lctime/characterization/leakage_power.py::test_bitsequence_to_piece_wise_linear PASSED [ 34%]
src/lctime/characterization/timing_sequential.py::test_step_wave PASSED  [ 35%]
src/lctime/characterization/timing_sequential.py::test_step_wave_addition PASSED [ 36%]
src/lctime/characterization/timing_sequential.py::test_piece_wise_linear PASSED [ 37%]
src/lctime/characterization/timing_sequential.py::test_pulse_wave PASSED [ 38%]
src/lctime/characterization/timing_sequential.py::test_pulse_wave_negative PASSED [ 40%]
src/lctime/characterization/timing_sequential.py::test_pulse_wave_positive PASSED [ 41%]
src/lctime/characterization/timing_sequential.py::test_bitsequence_to_piece_wise_linear PASSED [ 42%]
src/lctime/characterization/test_ngspice_subprocess.py::test_version_number PASSED [ 43%]
src/lctime/characterization/test_ngspice_subprocess.py::test_simple_simulation /nix/store/qdrglwjx34v2bi7dk5axc6rqa7qp65c6-pytest-check-hook/nix-support/setup-hook: line 23:  6389 Trace/BPT trap: 5          /nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python312Packages.liberty-parser
<pre>__________________________ test_parse_liberty_freepdk __________________________

    def test_parse_liberty_freepdk():
        import os.path
        lib_file = os.path.join(os.path.dirname(__file__), &#x27;../../test_data/gscl45nm.lib&#x27;)

        data = open(lib_file).read()

        library = parse_liberty(data)
        assert isinstance(library, Group)

        library_str = str(library)
&gt;       open(&#x27;/tmp/lib.lib&#x27;, &#x27;w&#x27;).write(library_str)
        ^^^^^^^^^^^^^^^^^^^^^^^^^
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/lib.lib&#x27;

src/liberty/parser.py:460: PermissionError
=========================== short test summary info ============================
FAILED src/liberty/parser.py::test_parse_liberty_freepdk - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/lib.lib&#x27;
========================= 1 failed, 45 passed in 0.94s =========================</pre>
