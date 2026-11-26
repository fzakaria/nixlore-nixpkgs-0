From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 23:21:46 +0000
Message-ID: <593451.c7205477109@nixpkgs.nixlore.dev>
In-Reply-To: <593451@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#issuecomment-7205477109
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593451`
Commit: `86ead0ca38d14223a05866f4ae5f9aeac88ce557`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.itk
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.ngff-zarr
- python313Packages.ngff-zarr.dist
- python314Packages.itk
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.ngff-zarr
- python314Packages.ngff-zarr.dist

---

Error logs: `x86_64-linux`

python313Packages.itk
<pre>[ 77%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsRelabelImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsRelabelLabelMapFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkSubtractImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsUniqueLabelMapFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkSymmetricEigenAnalysisImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkTanImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkTernaryAddImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkTernaryMagnitudeImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkTernaryMagnitudeSquaredImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkVectorIndexSelectionCastImageFilterPython.cpp.o
[ 77%] Linking CXX shared module ../../Generators/Python/itk/_ITKLabelMapPython.abi3.so
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkVectorMagnitudeImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkVectorRescaleIntensityImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkWeightedAddImageFilterPython.cpp.o
[ 77%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkXorImageFilterPython.cpp.o
[ 77%] Linking CXX shared module ../../Generators/Python/itk/_ITKImageIntensityPython.abi3.so
[ 77%] Built target ITKCommonPython
[ 77%] Built target ITKLabelMapPython
[ 77%] Built target ITKImageIntensityPython
make: *** [Makefile:159: all] Error 2</pre>

python314Packages.itk
<pre>[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShapeOpeningLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKImageIntensity/CMakeFiles/ITKImageIntensityPython.dir/itkXorImageFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShapePositionLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShapeRelabelImageFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShapeRelabelLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShapeUniqueLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkShiftScaleLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsKeepNObjectsLabelMapFilterPython.cpp.o
[ 78%] Linking CXX shared module ../../Generators/Python/itk/_ITKImageIntensityPython.abi3.so
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsOpeningLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsPositionLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsRelabelImageFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsRelabelLabelMapFilterPython.cpp.o
[ 78%] Building CXX object Wrapping/Modules/ITKLabelMap/CMakeFiles/ITKLabelMapPython.dir/itkStatisticsUniqueLabelMapFilterPython.cpp.o
[ 78%] Linking CXX shared module ../../Generators/Python/itk/_ITKLabelMapPython.abi3.so
[ 78%] Built target ITKCommonPython
[ 78%] Built target ITKLabelMapPython
[ 78%] Built target ITKImageIntensityPython
make: *** [Makefile:159: all] Error 2</pre>
