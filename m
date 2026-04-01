From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydicom: 3.0.1 -> 3.0.2
Date: Wed, 01 Apr 2026 07:00:10 +0000
Message-ID: <502655.r4042124078@nixpkgs.nixlore.dev>
In-Reply-To: <502655@nixpkgs.nixlore.dev>
References: <502655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502655#pullrequestreview-4042124078
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the error logs, the issues do not seem to be related to the upgrade itself.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502655`
Commit: `7421792993d3a03392077354d65a7a0651829029`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- expliot
- expliot.dist
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- spyder.dist (python313Packages.spyder.dist)
- python314Packages.highdicom
- python314Packages.highdicom.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.spyder.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

  :white_check_mark: 108 packages built:

- exo
- exo.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg-openjpeg
- python314Packages.pylibjpeg-openjpeg.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pylibjpeg.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `x86_64-linux`

expliot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built expliot-0.11.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/expliot-0.11.1...OK
Repacking wheel as ./expliot-0.11.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for expliot-0.11.1-py3-none-any.whl
  - cmd2&lt;3.0.0,&gt;=2.4.3 not satisfied by version 3.2.1</pre>

intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/knbbw4ic78pychh3vi5sfxckg9mv36ab-python3.13-intensity-normalization-3.0.1/lib/python3.13/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/vsl4jyf85d5z3x38ax0fp4qqg125v5wf-python3.13-scipy-1.17.1/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
================== 2 failed, 69 passed, 2 warnings in 26.91s ===================</pre>

python313Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/fwx540a542ibyxhqphnii8hlqgk9wl75-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/fwx540a542ibyxhqphnii8hlqgk9wl75-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/99w6x42df9rx1s2xclbd4hywa2hpc5fn-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/99w6x42df9rx1s2xclbd4hywa2hpc5fn-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/99w6x42df9rx1s2xclbd4hywa2hpc5fn-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 393.61s (0:06:33) ==========</pre>

python313Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

python313Packages.spyder-kernels
<pre>adding &#x27;spyder_kernels/utils/mpl.py&#x27;
adding &#x27;spyder_kernels/utils/nsview.py&#x27;
adding &#x27;spyder_kernels/utils/pythonenv.py&#x27;
adding &#x27;spyder_kernels/utils/style.py&#x27;
adding &#x27;spyder_kernels/utils/test_utils.py&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/AUTHORS.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/METADATA&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;spyder_kernels-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built spyder_kernels-3.1.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder_kernels-3.1.3-py3-none-any.whl
  - ipykernel&lt;7,&gt;=6.29.3 not satisfied by version 7.1.0</pre>

python314Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/qlkly04jh7rayhfvdhdvdsg5hv48b81w-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/qlkly04jh7rayhfvdhdvdsg5hv48b81w-python3.14-pylibjpeg-openjpeg-2.5.0/lib/python3.14/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python 3.15. Use PyImport_ImportModule() instead.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/i29wxy352g6c34bxyx17hddczsi0dik4-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/i29wxy352g6c34bxyx17hddczsi0dik4-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/i29wxy352g6c34bxyx17hddczsi0dik4-python3.14-pydicom-3.0.2/lib/python3.14/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it contains 128 bytes of excess padding to be removed
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 433.79s (0:07:13) ==========</pre>

python314Packages.intensity-normalization
<pre>
            normalized_data = data / scaling_factor
            return image.with_data(normalized_data)

        except Exception as e:
&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/hx412pvhjgxnsvjrgmw6wkb6hk8dhjmi-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/xxswsw9nn7v8j2ib1z1vlkazsil8gip1-python3.14-scipy-1.17.1/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:501: RuntimeWarning: invalid value encountered in divide
    slope = (y_hi - y_lo) / (x_hi - x_lo)[:, None]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
================== 2 failed, 69 passed, 2 warnings in 29.76s ===================</pre>

python314Packages.nitime
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitime
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --cov=nitime --cov-report=xml
  inifile: /build/nitime-0.12.1/pyproject.toml
  rootdir: /build/nitime-0.12.1
</pre>

python314Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 17 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 17 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 17 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 26941.46ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 51 warnings in 538.04s (0:08:58) =</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
