From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.9.3 -> 2.10.2
Date: Wed, 15 Jul 2026 14:13:02 +0000
Message-ID: <541146.c4981567479@nixpkgs.nixlore.dev>
In-Reply-To: <541146@nixpkgs.nixlore.dev>
References: <541146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541146#issuecomment-4981567479
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541146`
Commit: `d632772ad87cd3391b6e0f83c039ba8129aded24`

---
### `x86_64-linux`

  :x: 84 packages failed to build:

- ants
- appcsxcad
- bambuddy
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdcm
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- optiland
- otb
- paraview
- parmmg
- pcl
- python313Packages.dicom2nifti
- python313Packages.emmiai-noether
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.pymedio
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.dicom2nifti
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.pymedio
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- qgis-ltr
- rtabmap
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6

  :white_check_mark: 5 packages built:

- entwine
- grass
- pdal
- qgis
- saga

---

Error logs: `x86_64-linux`

python313Packages.vtk
<pre>[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates2D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates3D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 39%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
[ 39%] Linking CXX shared library ../../lib/libvtkFiltersCore.so
[ 39%] Built target FiltersCore
make: *** [Makefile:136: all] Error 2</pre>

vtk
<pre>[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates2D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates3D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 51%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
[ 51%] Linking CXX shared library ../../lib/libvtkFiltersCore.so
[ 51%] Built target FiltersCore
make: *** [Makefile:136: all] Error 2</pre>

vtk-full
<pre>[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates2D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates3D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 42%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
[ 42%] Linking CXX shared library ../../lib/libvtkFiltersCore.so
[ 42%] Built target FiltersCore
make: *** [Makefile:136: all] Error 2</pre>

vtkWithQt6
<pre>[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates2D.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplates3D.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkSynchronizedTemplatesCutter3D.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTensorGlyph.cxx.o
[ 49%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThreshold.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkThresholdPoints.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTransposeTable.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleFilter.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTriangleMeshPointNormals.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeBender.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkTubeFilter.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridQuadricDecimation.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkUnstructuredGridToExplicitStructuredGrid.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorDot.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVectorNorm.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkVoronoi2D.cxx.o
[ 50%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkWindowedSincPolyDataFilter.cxx.o
[ 50%] Linking CXX shared library ../../lib/libvtkFiltersCore.so
[ 50%] Built target FiltersCore
make: *** [Makefile:136: all] Error 2</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/cz5x93hcg8yfv2yf09yim8qjwmfrxyfl-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
