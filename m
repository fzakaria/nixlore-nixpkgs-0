From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python3.11-uncertainties`
Date: Mon, 27 Oct 2025 11:56:17 +0000
Message-ID: <456174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456174
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Update flake
2. Rebuild

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nmjiqxxjds4j3rbwgza59wd49djcrpm3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uncertainties/unumpy/ulinalg.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 3.2.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating uncertainties.egg-info
writing uncertainties.egg-info/PKG-INFO
writing dependency_links to uncertainties.egg-info/dependency_links.txt
writing requirements to uncertainties.egg-info/requires.txt
writing top-level names to uncertainties.egg-info/top_level.txt
writing manifest file 'uncertainties.egg-info/SOURCES.txt'
reading manifest file 'uncertainties.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'uncertainties.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/7zzbfwgm40459jk4kmjcf1dpwqrjkxwa-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/uncertainties
copying uncertainties/__init__.py -> build/lib/uncertainties
copying uncertainties/core.py -> build/lib/uncertainties
copying uncertainties/formatting.py -> build/lib/uncertainties
copying uncertainties/ops.py -> build/lib/uncertainties
copying uncertainties/parsing.py -> build/lib/uncertainties
copying uncertainties/umath.py -> build/lib/uncertainties
copying uncertainties/umath_core.py -> build/lib/uncertainties
copying uncertainties/version.py -> build/lib/uncertainties
creating build/lib/uncertainties/unumpy
copying uncertainties/unumpy/__init__.py -> build/lib/uncertainties/unumpy
copying uncertainties/unumpy/core.py -> build/lib/uncertainties/unumpy
copying uncertainties/unumpy/ulinalg.py -> build/lib/uncertainties/unumpy
running egg_info
writing uncertainties.egg-info/PKG-INFO
writing dependency_links to uncertainties.egg-info/dependency_links.txt
writing requirements to uncertainties.egg-info/requires.txt
writing top-level names to uncertainties.egg-info/top_level.txt
reading manifest file 'uncertainties.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'uncertainties.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/uncertainties
copying build/lib/uncertainties/__init__.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/core.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/formatting.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/ops.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/parsing.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/umath.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/umath_core.py -> build/bdist.linux-x86_64/wheel/./uncertainties
copying build/lib/uncertainties/version.py -> build/bdist.linux-x86_64/wheel/./uncertainties
creating build/bdist.linux-x86_64/wheel/uncertainties/unumpy
copying build/lib/uncertainties/unumpy/__init__.py -> build/bdist.linux-x86_64/wheel/./uncertainties/unumpy
copying build/lib/uncertainties/unumpy/core.py -> build/bdist.linux-x86_64/wheel/./uncertainties/unumpy
copying build/lib/uncertainties/unumpy/ulinalg.py -> build/bdist.linux-x86_64/wheel/./uncertainties/unumpy
running install_egg_info
Copying uncertainties.egg-info to build/bdist.linux-x86_64/wheel/./uncertainties-3.2.3-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/uncertainties-3.2.3.dist-info/WHEEL
creating '/build/source/dist/.tmp-2pp_fmbc/uncertainties-3.2.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'uncertainties/__init__.py'
adding 'uncertainties/core.py'
adding 'uncertainties/formatting.py'
adding 'uncertainties/ops.py'
adding 'uncertainties/parsing.py'
adding 'uncertainties/umath.py'
adding 'uncertainties/umath_core.py'
adding 'uncertainties/version.py'
adding 'uncertainties/unumpy/__init__.py'
adding 'uncertainties/unumpy/core.py'
adding 'uncertainties/unumpy/ulinalg.py'
adding 'uncertainties-3.2.3.dist-info/licenses/LICENSE.txt'
adding 'uncertainties-3.2.3.dist-info/METADATA'
adding 'uncertainties-3.2.3.dist-info/WHEEL'
adding 'uncertainties-3.2.3.dist-info/top_level.txt'
adding 'uncertainties-3.2.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built uncertainties-3.2.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for uncertainties-3.2.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed uncertainties-3.2.3-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/66a0q6n1z7jp3iwrq0nb38p85biifdrr-python3.11-uncertainties-3.2.3
checking for references to /build/ in /nix/store/66a0q6n1z7jp3iwrq0nb38p85biifdrr-python3.11-uncertainties-3.2.3...
patching script interpreter paths in /nix/store/66a0q6n1z7jp3iwrq0nb38p85biifdrr-python3.11-uncertainties-3.2.3
stripping (with command strip and flags -S -p) in  /nix/store/66a0q6n1z7jp3iwrq0nb38p85biifdrr-python3.11-uncertainties-3.2.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/7fr7ijh49l80m852q7syxan7jwghr4cq-python3.11-uncertainties-3.2.3-dist
checking for references to /build/ in /nix/store/7fr7ijh49l80m852q7syxan7jwghr4cq-python3.11-uncertainties-3.2.3-dist...
patching script interpreter paths in /nix/store/7fr7ijh49l80m852q7syxan7jwghr4cq-python3.11-uncertainties-3.2.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: uncertainties
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.11.14, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
collected 748 items

tests/test_formatting.py ......................................x........ [  6%]
........................................................................ [ 15%]
........................................................................ [ 25%]
.............................................                            [ 31%]
tests/test_performance.py F.....                                         [ 32%]
tests/test_power.py .................................................... [ 39%]
.......                                                                  [ 40%]
tests/test_ulinalg.py ..                                                 [ 40%]
tests/test_umath.py .................................................... [ 47%]
........................................................................ [ 57%]
........................................................................ [ 66%]
........................................................................ [ 76%]
.................                                                        [ 78%]
tests/test_uncertainties.py ............................................ [ 84%]
........................................................................ [ 94%]
.........................s.........                                      [ 98%]
tests/test_unumpy.py .........                                           [100%]

=================================== FAILURES ===================================
______________________ test_repeated_summation_complexity ______________________

    def test_repeated_summation_complexity():
        """
        Test that the execution time is linear in summation length
        """
        approx_execution_time_per_n = 10e-6  # 10 us
        target_test_duration = 1  # 1 s

        n_list = [10, 100, 1000, 10000, 100000]
        t_list = []
        for n in n_list:
            """
            Choose the number of repetitions so that the test takes target_test_duration
            assuming the timing of a single run is approximately
            N * approx_execution_time_per_n
            """
            # Choose the number of repetitions so that the test
            single_rep_duration = n * approx_execution_time_per_n
            num_reps = int(target_test_duration / single_rep_duration)

            t_tot = timeit.timeit(
                lambda: repeated_summation(n),
                number=num_reps,
                timer=time.process_time,
            )
            t_single = t_tot / num_reps
            t_list.append(t_single)
        n0 = n_list[0]
        t0 = t_list[0]
        for n, t in zip(n_list[1:], t_list[1:]):
            # Check that the plot of t vs n is linear on a log scale to within 10%
            # See PR 275
>           assert 0.9 * log10(n / n0) < log10(t / t0) < 1.1 * log10(n / n0)
E           assert (0.9 * 1.0) < 0.8368221407280931
E            +  where 1.0 = log10((100 / 10))
E            +  and   0.8368221407280931 = log10((0.001103000798 / 0.00016060301200000003))

tests/test_performance.py:51: AssertionError
=============================== warnings summary ===============================
tests/test_performance.py:55
  /build/source/tests/test_performance.py:55: PytestUnknownMarkWarning: Unknown pytest.mark.benchmark - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.benchmark

uncertainties/core.py:1024: 1 warning
tests/test_formatting.py: 42 warnings
tests/test_umath.py: 1 warning
tests/test_uncertainties.py: 4 warnings
tests/test_unumpy.py: 5 warnings
  /build/source/uncertainties/core.py:1024: UserWarning: Using UFloat objects with std_dev==0 may give unexpected results.
    warn("Using UFloat objects with std_dev==0 may give unexpected results.")

tests/test_ulinalg.py: 99 warnings
tests/test_unumpy.py: 60 warnings
  /nix/store/h8yy1p2dz0ahdxmdddc64p42jkli3i86-python3.11-numpy-2.3.3/lib/python3.11/site-packages/numpy/matrixlib/defmatrix.py:70: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    return matrix(data, dtype=dtype, copy=False)

tests/test_ulinalg.py::test_list_inverse
  /build/source/tests/test_ulinalg.py:47: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    mat = unumpy.matrix([[x, x], [y, 0]])

tests/test_ulinalg.py::test_list_pseudo_inverse
  /build/source/tests/test_ulinalg.py:60: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    mat = unumpy.matrix([[x, x], [y, 0]])

tests/test_ulinalg.py::test_list_pseudo_inverse
  /build/source/tests/test_ulinalg.py:76: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    mat1 = unumpy.matrix([[x, y]])  # "Long" matrix

tests/test_ulinalg.py::test_list_pseudo_inverse
  /build/source/tests/test_ulinalg.py:77: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    mat2 = unumpy.matrix([[x, y], [1, 3 + x], [y, 2 * x]])  # "Tall" matrix

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:205: FutureWarning: umath.factorial() is deprecated. It will be removed in a future release.
    assert umath_core.factorial(4) == 24

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:219: FutureWarning: umath.trunc() is deprecated. It will be removed in a future release.
    assert func(x) == func(x.nominal_value)

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:222: FutureWarning: umath.trunc() is deprecated. It will be removed in a future release.
    assert isinstance(func(x), type(func(x.nominal_value)))

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:219: FutureWarning: umath.ceil() is deprecated. It will be removed in a future release.
    assert func(x) == func(x.nominal_value)

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:222: FutureWarning: umath.ceil() is deprecated. It will be removed in a future release.
    assert isinstance(func(x), type(func(x.nominal_value)))

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:219: FutureWarning: umath.floor() is deprecated. It will be removed in a future release.
    assert func(x) == func(x.nominal_value)

tests/test_umath.py::test_math_module
  /build/source/tests/test_umath.py:222: FutureWarning: umath.floor() is deprecated. It will be removed in a future release.
    assert isinstance(func(x), type(func(x.nominal_value)))

tests/test_uncertainties.py::test_int_div
  /build/source/tests/test_uncertainties.py:345: FutureWarning: AffineScalarFunc.__floordiv__() is deprecated. It will be removed in a future release.
    x = ufloat(3.9, 2) // 2

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:361: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert a < b

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:362: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert a < 3

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:363: FutureWarning: AffineScalarFunc.__gt__() is deprecated. It will be removed in a future release.
    assert 3 < b  # This is first given to int.__lt__()

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:374: FutureWarning: AffineScalarFunc.__gt__() is deprecated. It will be removed in a future release.
    assert x > 1

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:377: FutureWarning: AffineScalarFunc.__ge__() is deprecated. It will be removed in a future release.
    assert not (x >= 3)

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:378: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert not (x < 3)

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:463: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert correct_result == getattr(x, op)(y)

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:463: FutureWarning: AffineScalarFunc.__le__() is deprecated. It will be removed in a future release.
    assert correct_result == getattr(x, op)(y)

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:463: FutureWarning: AffineScalarFunc.__gt__() is deprecated. It will be removed in a future release.
    assert correct_result == getattr(x, op)(y)

tests/test_uncertainties.py::test_comparison_ops
  /build/source/tests/test_uncertainties.py:463: FutureWarning: AffineScalarFunc.__ge__() is deprecated. It will be removed in a future release.
    assert correct_result == getattr(x, op)(y)

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1106: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert len(x < numpy.arange(10)) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1107: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert len(numpy.arange(10) > x) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1108: FutureWarning: AffineScalarFunc.__le__() is deprecated. It will be removed in a future release.
    assert len(x <= numpy.arange(10)) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1109: FutureWarning: AffineScalarFunc.__le__() is deprecated. It will be removed in a future release.
    assert len(numpy.arange(10) >= x) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1110: FutureWarning: AffineScalarFunc.__gt__() is deprecated. It will be removed in a future release.
    assert len(x > numpy.arange(10)) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1111: FutureWarning: AffineScalarFunc.__gt__() is deprecated. It will be removed in a future release.
    assert len(numpy.arange(10) < x) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1112: FutureWarning: AffineScalarFunc.__ge__() is deprecated. It will be removed in a future release.
    assert len(x >= numpy.arange(10)) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1113: FutureWarning: AffineScalarFunc.__ge__() is deprecated. It will be removed in a future release.
    assert len(numpy.arange(10) <= x) == 10

tests/test_uncertainties.py::test_numpy_comparison
  /build/source/tests/test_uncertainties.py:1117: FutureWarning: AffineScalarFunc.__ge__() is deprecated. It will be removed in a future release.
    assert numpy.all((x >= numpy.arange(3)) == [True, False, False])

tests/test_unumpy.py::test_numpy
  /build/source/tests/test_unumpy.py:41: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert len(arr[arr > ufloat(1.5, 0.1)]) == 1

tests/test_unumpy.py::test_numpy
  /build/source/tests/test_unumpy.py:43: FutureWarning: AffineScalarFunc.__lt__() is deprecated. It will be removed in a future release.
    assert len(prod1[prod1 < prod1 * prod2]) == 2

tests/test_unumpy.py::test_numpy
  /build/source/tests/test_unumpy.py:46: FutureWarning: AffineScalarFunc.__abs__() is deprecated. It will be removed in a future release.
    numpy.abs(arr + ufloat(-1, 0.1))

tests/test_unumpy.py::test_matrix
  /build/source/tests/test_unumpy.py:78: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[ufloat(10, 1), -3.1], [0, ufloat(3, 0)]])

tests/test_unumpy.py::test_inverse
  /build/source/tests/test_unumpy.py:110: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[ufloat(10, 1), -3.1], [0, ufloat(3, 0)]])

tests/test_unumpy.py::test_inverse
  /build/source/tests/test_unumpy.py:142: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[x, x], [0, 3 + 2 * x]])

tests/test_unumpy.py::test_wrap_array_func
  /build/source/tests/test_unumpy.py:196: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[ufloat(10, 1), -3.1], [0, ufloat(3, 0)], [1, -3.1]])

tests/test_unumpy.py::test_pseudo_inverse
  /build/source/tests/test_unumpy.py:214: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[ufloat(10, 1), -3.1], [0, ufloat(3, 0)], [1, -3.1]])

tests/test_unumpy.py::test_pseudo_inverse
  /build/source/tests/test_unumpy.py:226: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([vector, vector])

tests/test_unumpy.py::test_pseudo_inverse
  /build/source/tests/test_unumpy.py:233: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    m = unumpy.matrix([[ufloat(10, 1), 0], [3, 0]])

tests/test_unumpy.py::test_component_extraction
  /build/source/tests/test_unumpy.py:288: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    mat = unumpy.matrix(arr)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_performance.py::test_repeated_summation_complexity - assert (0.9 * 1.0) < 0.8368221407280931
====== 1 failed, 745 passed, 1 skipped, 1 xfailed, 255 warnings in 22.21s ======
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.3) 2.31.2`
 - nixpkgs: `/nix/store/pv11fms46b44vv50nvi3l1ckjdlrm6lf-source`

### Notify maintainers

@rnhmjoj @doronbehar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456174
