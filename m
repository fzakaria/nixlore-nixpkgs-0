From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python313Packages.pydicom: 3.0.1 -> 3.0.2
Date: Thu, 02 Apr 2026 15:08:05 +0000
Message-ID: <505739.r4051339357@nixpkgs.nixlore.dev>
In-Reply-To: <505739@nixpkgs.nixlore.dev>
References: <505739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505739#pullrequestreview-4051339357
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, failures are not related to the change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505739`
Commit: `71c3b7b910ff485b06ac1eff92a5b11929795041`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 4 packages failed to build:

- python312Packages.highdicom
- python312Packages.highdicom.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist

  :white_check_mark: 118 packages built:

- expliot
- expliot.dist
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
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
- python313Packages.nitime
- python313Packages.nitime.dist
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
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist

---

Error logs: `x86_64-linux`

python312Packages.highdicom
<pre>    warn_and_log(

tests/test_content.py::TestVOILUTTransformation::test_construction_sigmoid
  /nix/store/3jwjn0vkz1gb47xmz6vszl4pfppc0h2f-python3.12-highdicom-0.27.0/lib/python3.12/site-packages/highdicom/pixels.py:470: RuntimeWarning: overflow encountered in multiply
    -4.0 * offset_array /

tests/test_content.py::TestVOILUTTransformation::test_construction_sigmoid
  /nix/store/3jwjn0vkz1gb47xmz6vszl4pfppc0h2f-python3.12-highdicom-0.27.0/lib/python3.12/site-packages/highdicom/pixels.py:469: RuntimeWarning: overflow encountered in exp
    exp_term = np.exp(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/7slskzwbkv7jkxwrcfv524d8a8jsvg6j-python3.12-pydicom-3.0.2/lib/python3.12/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/7slskzwbkv7jkxwrcfv524d8a8jsvg6j-python3.12-pydicom-3.0.2/lib/python3.12/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/7slskzwbkv7jkxwrcfv524d8a8jsvg6j-python3.12-pydicom-3.0.2/lib/python3.12/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it containd
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
=========== 1 failed, 1897 passed, 106 warnings in 235.43s (0:03:55) ===========</pre>

python313Packages.highdicom
<pre>tests/test_sc.py: 16 warnings
tests/test_seg.py: 17960 warnings
  /nix/store/1j2i23aplhq5xsgbpbfb7q33gr8bw34x-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:693: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and schedule.
    return_code, buffer = _openjpeg.encode_buffer(

tests/test_frame.py: 5 warnings
tests/test_seg.py: 10740 warnings
  /nix/store/1j2i23aplhq5xsgbpbfb7q33gr8bw34x-python3.13-pylibjpeg-openjpeg-2.5.0/lib/python3.13/site-packages/openjpeg/utils.py:548: DeprecationWarning: PyImport_ImportModuleNoBlock() is deprecated and schedule.
    return_code, buffer = _openjpeg.encode_array(

tests/test_image.py::test_combined_transform_all_test_files
tests/test_image.py::test_imread_all_test_files[/nix/store/3vfdad3vcdjapgzx1ygv2i0l5blw1a5p-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
tests/test_io.py::test_all_images[/nix/store/3vfdad3vcdjapgzx1ygv2i0l5blw1a5p-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/data/test_files/MR_small_padded.dcm-None]
  /nix/store/3vfdad3vcdjapgzx1ygv2i0l5blw1a5p-python3.13-pydicom-3.0.2/lib/python3.13/site-packages/pydicom/pixels/decoders/base.py:814: UserWarning: The pixel data is 8320 bytes long, which indicates it containd
    warn_and_log(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::TestBase::test_series_datetime - ValueError: &#x27;series_time&#x27; must not be later than content time.
========== 1 failed, 1897 passed, 28859 warnings in 261.81s (0:04:21) ==========</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
