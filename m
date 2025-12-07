From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.2.1 -> 3.2.2
Date: Sun, 07 Dec 2025 10:21:55 +0000
Message-ID: <446931.r3549206759@nixpkgs.nixlore.dev>
In-Reply-To: <446931@nixpkgs.nixlore.dev>
References: <446931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446931#pullrequestreview-3549206759
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, no new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446931`
Commit: `e9e8affbcbe8545cab57cd09fbe82088ba7ea9e8`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 3 packages failed to build:

- ants
- mrtrix
- vtk-dicom

  :white_check_mark: 159 packages built:

- c3d
- elastix
- expliot
- expliot.dist
- ezminc
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- otb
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
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.itk
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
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
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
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
- python313Packages.gdcm
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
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
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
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
- simpleitk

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

vtk-dicom
<pre>Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/k0af0wm01rbwvbdjrh21j5vmvcmqy7vn-gdcm-3.2.2/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

CMake Error at /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config-common.cmake:264 (target_link_libraries):
  Cannot specify link libraries for target &quot;adios2::cxx11&quot; which is not built
  by this project.
Call Stack (most recent call first):
  /nix/store/3kcibf22q0x7kg50gwy1v8iv1rkrjyp8-adios2-2.11.0/lib/cmake/adios2/adios2-config.cmake:30 (include)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/VTK-vtk-module-find-packages.cmake:403 (find_package)
  /nix/store/zasfl8rmq0v7bzr3xhhzq6l7fs2hnn0r-vtk-9.5.2/lib/cmake/vtk/vtk-config.cmake:171 (include)
  /nix/store/k0af0wm01rbwvbdjrh21j5vmvcmqy7vn-gdcm-3.2.2/lib/gdcm-3.2/UseGDCM.cmake:24 (find_package)
  Source/CMakeLists.txt:166 (include)

-- Configuring incomplete, errors occurred!</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
