From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.9.2 -> 2.9.3
Date: Thu, 04 Dec 2025 09:27:20 +0000
Message-ID: <467401.c3611076849@nixpkgs.nixlore.dev>
In-Reply-To: <467401@nixpkgs.nixlore.dev>
References: <467401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467401#issuecomment-3611076849
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467401`
Commit: `dc6c55893a69981f580347e88e4314e30a30b415`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- ants
- mrtrix
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- vtk-dicom

  :white_check_mark: 120 packages built:

- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- grass
- itk (itk_5)
- itk_5_2
- mirtk
- octavePackages.dicom
- openems
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- pdal
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.gdcm
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.itk
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vtk
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- rtabmap
- saga
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

ants
<pre>-- AverageImages
-- simpleSynRegistration
-- CompositeTransformUtil
-- CreateDisplacementField
-- ConvertTransformFile
-- compareTwoTransforms
-- SuperResolution
-- TimeSCCAN
-- TextureCooccurrenceFeatures
-- TextureRunLengthFeatures
-- ImageIntensityStatistics
-- GetConnectedComponentsFeatureImages
-- DeNrrd
-- StackSlices
-- antsSurf VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- antsVol VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- GetMeshAndTopology VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- CheckTopology VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- WarpVTKPolyDataMultiTransform VTK::RenderingVolumeOpenGL2;VTK::CommonCore;VTK::CommonDataModel;VTK::IOGeometry;VTK::IOXML;VTK::IOLegacy;VTK::IOPLY;VTK::FiltersModeling;VTK::ImagingStencil;VTK::ImagingGeneral;VTK::RenderingAnnotation;VTK::FiltersExtraction
-- Configuring incomplete, errors occurred!</pre>

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/phonon/test_gruneisen.py:94: Phonopy not present
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import 'openbabel': No module named 'openbabel'
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import 'openbabel': No module named 'openbabel'
1 failed, 3005 passed, 214 skipped, 445152 warnings in 829.29s (0:13:49)</pre>

vtk-dicom
<pre>Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/z0q98ls9z1bwq65kj90ykkcd8ziv48qp-gdcm-3.2.1/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

CMake Error at /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config-common.cmake:264 (target_link_libraries):
  Cannot specify link libraries for target "adios2::cxx11" which is not built
  by this project.
Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/z0q98ls9z1bwq65kj90ykkcd8ziv48qp-gdcm-3.2.1/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

-- Configuring incomplete, errors occurred!</pre>
