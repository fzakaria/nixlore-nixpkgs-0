From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli11: 2.6.2 -> 2.7.2
Date: Sun, 25 Oct 2026 08:43:32 +0000
Message-ID: <547625.r5642307587@nixpkgs.nixlore.dev>
In-Reply-To: <547625@nixpkgs.nixlore.dev>
References: <547625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547625#pullrequestreview-5642307587
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547625`
Commit: `e6b7b98223da7b257354f0f87dbae71fd135ed9c`

---
### `x86_64-linux`

  ⏩ 5 packages present in ofBorg's evaluation, but not found in the checkout:

- noctalia-qs
- noctalia-shell
- python313Packages.pymedio
- python314Packages.pymedio
- tests.config-nix-unit

  ❌ 3 packages failed to build:

- optiland
- python314Packages.optiland
- sasview

  ✅ 106 packages built:

- cli11
- ausaxs
- ctpv
- elastix
- gdcm
- ants
- csxcad
- gummy
- gz-math (python313Packages.gz-math, python314Packages.gz-math)
- gz-utils
- iptsd
- itk (itk_5)
- itk_5_2
- justbuild
- c3d
- linux-enable-ir-emitter
- linyaps-box
- howdy
- ezminc
- mamba-cpp
- mirtk
- micromamba
- cloudcompare
- appcsxcad
- octavePackages.dicom
- mrtrix
- linyaps
- mu
- openems
- osm2pgsql
- parmmg
- nominatim
- pcl
- elmerfem
- paraview
- lbdb
- exhibit
- python313Packages.gdcm
- otb
- bambuddy
- freecad
- f3d
- python313Packages.dicom2nifti
- python313Packages.itk
- python313Packages.napari-nifti
- python313Packages.medvol
- python313Packages.opencv4Full
- python313Packages.medpy
- python313Packages.f3d
- python313Packages.pyotb
- python313Packages.python-csxcad
- python313Packages.emsutil
- python313Packages.emerge
- python313Packages.pyradiomics
- python313Packages.simpleitk
- python314Packages.dicom2nifti
- python313Packages.gstools
- python313Packages.fast-simplification
- python313Packages.mayavi
- python313Packages.optiland
- python314Packages.emsutil
- python314Packages.gdcm
- python314Packages.emerge
- python314Packages.gstools
- python314Packages.itk
- python314Packages.medpy
- python314Packages.medvol
- python313Packages.vtk
- python314Packages.fast-simplification
- python314Packages.napari-nifti
- python313Packages.ngff-zarr
- python314Packages.opencv4Full
- python313Packages.emmiai-noether
- python314Packages.pyotb
- python314Packages.mayavi
- python314Packages.f3d
- python314Packages.simpleitk
- python314Packages.pyradiomics
- python314Packages.emmiai-noether
- python313Packages.pyvista
- quickshell
- python314Packages.vtk
- qcsxcad
- python314Packages.pyvista
- python314Packages.python-csxcad
- rtabmap
- shadps4
- simpleitk
- ueberzugpp
- vtk (vtk_9_5)
- vtk-dicom
- shadps4-qtlauncher
- vtkWithQt6
- vtk-full
- python314Packages.ngff-zarr
- wivrn
- python313Packages.pykrige
- sail-riscv
- python313Packages.torchio
- vtk_9_6
- python314Packages.torchio
- python313Packages.multiscale-spatial-image
- ytfzf
- python314Packages.pykrige
- python314Packages.multiscale-spatial-image
- therion

---

python314Packages.optiland
<pre>tests/test_analysis.py::TestRadiantIntensity::test_intensity_autodiff[backend=torch]
  /build/source/optiland/materials/material.py:109: OptilandMaterialWarning: Material &#x27;bk7&#x27; matches exactly in multiple catalogs [&#x27;cdgm&#x27;, &#x27;hikari&#x27;, &#x27;hoya&#x27;, &#x27;lzos&#x27;, &#x27;ohara&#x27;, &#x27;schott&#x27;, &#x27;sumita&#x27;]; resolved to catalog &#x27;schott&#x27;. Pass catalog=&lt;name&gt; to disambiguate and silence this warning.
    file, self.material_data = self._retrieve_file()

tests/test_huygens_psf.py::TestHuygensPSF::test_view_invalid_projection
  /build/source/tests/test_huygens_psf.py:471: UserWarning: The PSF view has a high oversampling factor (4.13). Results may be inaccurate.
    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_axial_ray_misses - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_radial_ray_hits - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_ray_outside_z_range_misses - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestCylindricalFrustumGeometry::test_normal_points_outward - TypeError: unsupported operand type(s) for -: &#x27;numpy.ndarray&#x27; and &#x27;Tensor&#x27;
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_hits_annulus - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_hits_inner_hole_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_ray_outside_outer_radius_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_parallel_ray_misses - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
FAILED tests/nonsequential/test_nsq_refactor.py::TestAnnularPlaneGeometry::test_normal_direction - RuntimeError: Can&#x27;t call numpy() on Tensor that requires grad. Use tensor.d...
= 9 failed, 11853 passed, 251 skipped, 2 xfailed, 2007 warnings in 109.41s (0:01:49) =</pre>

Reviewed-by: returntoreality <returntoreality@users.noreply.github.com>
