From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 12.10 -> 12.11
Date: Tue, 13 Jan 2026 11:32:51 +0000
Message-ID: <471838.c3743839660@nixpkgs.nixlore.dev>
In-Reply-To: <471838@nixpkgs.nixlore.dev>
References: <471838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471838#issuecomment-3743839660
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471838`
Commit: `370e9420b2ea84cb44bb21369979ea8a2ef7837b`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- ezminc
- itk_5_2
- otb
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 129 packages built:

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
- haskellPackages.primecount
- haskellPackages.primecount.doc
- haskellPackages.primesieve
- haskellPackages.primesieve.doc
- itk (itk_5)
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- openturns
- paraview
- parmmg
- parmmg.dev
- pcl
- primecount
- primecount.dev
- primecount.lib
- primecount.man
- primesieve
- primesieve.dev
- primesieve.lib
- primesieve.man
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
- python312Packages.openturns
- python312Packages.primecountpy
- python312Packages.primecountpy.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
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
- python313Packages.openturns
- python313Packages.primecountpy
- python313Packages.primecountpy.dist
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
- qcsxcad
- qcsxcad.dev
- rtabmap
- sage
- sageWithDoc
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

itk_5_2
<pre>[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 54%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spFactor.c.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 54%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spSolve.c.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 54%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spUtils.c.o
[ 54%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 55%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/sparse/spOutput.c.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 55%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 56%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 56%] Linking CXX shared library ../../../../../../../lib/libitkv3p_netlib-5.2.so
[ 56%] Built target itkv3p_netlib
[ 56%] Linking CXX shared library ../../../../../../../lib/libitkvnl-5.2.so
[ 56%] Built target itkvnl
make: *** [Makefile:156: all] Error 2</pre>

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:492: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
SKIPPED [19] tests/electronic_structure/test_plotter.py: No x_trans executable found
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
1 failed, 3005 passed, 214 skipped, 450884 warnings in 149.74s (0:02:29)</pre>

python312Packages.sfepy
<pre>  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/rwqk1879fwyz3yf25p46kywhfv8vbfa3-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/wmb16s8hw1vd25vvidwnncpzq126lcz3-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /build/source
  Working directory:
    /build/source/_skbuild/linux-x86_64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
