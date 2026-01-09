From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: use gdalMinimal instead of gdal
Date: Fri, 09 Jan 2026 13:40:49 +0000
Message-ID: <478275.c3728957298@nixpkgs.nixlore.dev>
In-Reply-To: <478275@nixpkgs.nixlore.dev>
References: <478275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478275#issuecomment-3728957298
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478275`
Commit: `66c0becebcc5fe29f59eca1aacb082b7b2160fc6`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- ezminc
- itk_5_2
- otb
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.torchio
- python314Packages.torchio.dist

  :white_check_mark: 92 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- exhibit
- f3d
- f3d.man
- freecad
- gdcm
- itk (itk_5)
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- paraview
- parmmg
- parmmg.dev
- pcl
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
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

itk_5_2
<pre>[ 54%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/opt/lbfgsb.c.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrBase.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsqrDense.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrBase.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/linalg/lsmrDense.cxx.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/toms/rpoly.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/datapac/camsun.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/simpson.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/mathews/trapezod.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spAllocate.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spBuild.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spFactor.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spSolve.c.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spUtils.c.o
[ 56%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spOutput.c.o
[ 56%] Linking CXX shared library ../../../../../../../lib/libitkv3p_netlib-5.2.so
[ 56%] Built target itkv3p_netlib
[ 56%] Linking CXX shared library ../../../../../../../lib/libitkvnl-5.2.so
[ 56%] Built target itkvnl
make: *** [Makefile:156: all] Error 2</pre>

python314Packages.pyvista
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/1mwp8ni7sf5153bdpxzhj9g7q0znjigs-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/__init__.py&quot;, line 14, in &lt;module&gt;
    from pyvista.core import *
  File &quot;/nix/store/1mwp8ni7sf5153bdpxzhj9g7q0znjigs-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/__init__.py&quot;, line 6, in &lt;module&gt;
    from ._typing_core import *
  File &quot;/nix/store/1mwp8ni7sf5153bdpxzhj9g7q0znjigs-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/_typing_core/__init__.py&quot;, line 5, in &lt;module&gt;
    from ._aliases import ArrayLike as ArrayLike
  File &quot;/nix/store/1mwp8ni7sf5153bdpxzhj9g7q0znjigs-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/_typing_core/_aliases.py&quot;, line 40, in &lt;module&gt;
    VectorLike.__doc__ = &quot;&quot;&quot;One-dimensional array-like object with numerical values.
    ^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;typing.Union&#x27; object attribute &#x27;__doc__&#x27; is read-only</pre>
