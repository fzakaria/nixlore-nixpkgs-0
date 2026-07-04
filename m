From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nibabel: 5.3.3 -> 5.4.2
Date: Sat, 04 Jul 2026 16:16:10 +0000
Message-ID: <538403.c4883020347@nixpkgs.nixlore.dev>
In-Reply-To: <538403@nixpkgs.nixlore.dev>
References: <538403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538403#issuecomment-4883020347
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538403`
Commit: `07cce70db5f949c031a59b43d658b06fbd4a78b8`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- intensity-normalization (python314Packages.intensity-normalization)
- python313Packages.heudiconv
- python313Packages.intensity-normalization
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python313Packages.niworkflows
- python313Packages.pymedio
- python313Packages.templateflow
- python314Packages.heudiconv
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.niworkflows
- python314Packages.pymedio
- python314Packages.templateflow

  :white_check_mark: 29 packages built:

- exo
- python313Packages.dcmstack
- python313Packages.dicom2nifti
- python313Packages.dipy
- python313Packages.fslpy
- python313Packages.nibabel
- python313Packages.nilearn
- python313Packages.nipy
- python313Packages.nipype
- python313Packages.nitime
- python313Packages.nitransforms
- python313Packages.pybids
- python313Packages.tinygrad
- python313Packages.torchio
- python313Packages.trx-python
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.dipy
- python314Packages.fslpy
- python314Packages.nibabel
- python314Packages.nilearn
- python314Packages.nipy
- python314Packages.nipype
- python314Packages.nitime
- python314Packages.nitransforms
- python314Packages.pybids
- python314Packages.tinygrad
- python314Packages.torchio
- python314Packages.trx-python

---

Error logs: `x86_64-linux`

intensity-normalization
<pre>&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/7dpmahb2lyyyldjn6zl3hvswz5p7jgk4-python3.14-intensity-normalization-3.0.1/lib/python3.14/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y3qv0v1jxz6imj2i42jvmn2jp67ycyn8-python3.14-scipy-1.18.0/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:514: RuntimeWarning: invalid value encountered in divide
    ((x_new - x_lo)/(x_hi - x_lo))[:, None] * y_hi

tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/y3qv0v1jxz6imj2i42jvmn2jp67ycyn8-python3.14-scipy-1.18.0/lib/python3.14/site-packages/scipy/interpolate/_interpolate.py:515: RuntimeWarning: invalid value encountered in divide
    + ((x_hi - x_new)/(x_hi - x_lo))[:, None] * y_lo

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
================== 2 failed, 69 passed, 4 warnings in 15.80s ===================</pre>

python313Packages.intensity-normalization
<pre>&gt;           raise NormalizationError(f&quot;LSQ transform failed: {e}&quot;) from e
E           intensity_normalization.domain.exceptions.NormalizationError: LSQ transform failed: only 0-dimensional arrays can be converted to Python scalars

/nix/store/zijhgvqpxw7p76h49nvqz3gw61kqf926-python3.13-intensity-normalization-3.0.1/lib/python3.13/site-packages/intensity_normalization/normalizers/population/lsq.py:77: NormalizationError
=============================== warnings summary ===============================
tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/5i0slfn12h8xwkc0g6snn6gn4dhvg7b7-python3.13-scipy-1.18.0/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:514: RuntimeWarning: invalid value encountered in divide
    ((x_new - x_lo)/(x_hi - x_lo))[:, None] * y_hi

tests/test_normalizers.py::TestNyulNormalizer::test_fit_transform_multiple
tests/test_services.py::TestNormalizationService::test_normalize_multiple_images_population_method
  /nix/store/5i0slfn12h8xwkc0g6snn6gn4dhvg7b7-python3.13-scipy-1.18.0/lib/python3.13/site-packages/scipy/interpolate/_interpolate.py:515: RuntimeWarning: invalid value encountered in divide
    + ((x_hi - x_new)/(x_hi - x_lo))[:, None] * y_lo

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_normalizers.py::TestLSQNormalizer::test_fit_transform_multiple - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
FAILED tests/test_services.py::TestIntegration::test_all_population_methods[lsq] - intensity_normalization.domain.exceptions.NormalizationError: LSQ transform...
================== 2 failed, 69 passed, 4 warnings in 13.86s ===================</pre>

python313Packages.ngff-zarr
<pre>FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_single_series_by_index - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_series_all - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_partial_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_no_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_2d - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_channels - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_unit_normalization - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_sample_axis - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_simple_rgb - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_unsupported_axis_warning - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_partial_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_without_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_sample_axis_sets_rgb_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_sample_axis_rgba_sets_four_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_ome_tiff_channel_colors_from_xml - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_non_rgb_multichannel_tiff_no_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_ome_tiff_rgb_s_axis_overrides_xml_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
= 26 failed, 467 passed, 4 skipped, 9 deselected, 1115 warnings in 292.71s (0:04:52) =</pre>

python313Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.31s ===============================</pre>

python314Packages.ngff-zarr
<pre>FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_single_series_by_index - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_series_all - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_partial_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_no_ome_metadata - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_2d - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_channels - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_unit_normalization - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_sample_axis - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_simple_rgb - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_unsupported_axis_warning - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_with_partial_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_file_to_ngff_images_without_channel_names - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_sample_axis_sets_rgb_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_tiff_sample_axis_rgba_sets_four_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_ome_tiff_channel_colors_from_xml - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_non_rgb_multichannel_tiff_no_channel_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
FAILED test/test_tiff_to_ngff_image.py::test_ome_tiff_rgb_s_axis_overrides_xml_colors - ValueError: zarr 3.2.1 &lt; 3 is not supported
= 26 failed, 467 passed, 4 skipped, 9 deselected, 1115 warnings in 275.68s (0:04:35) =</pre>

python314Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.33s ===============================</pre>
