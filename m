From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: use replaceVars instead of substitute where possible
Date: Tue, 01 Dec 2026 17:47:01 +0000
Message-ID: <595864.c7319842793@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864#issuecomment-7319842793
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595864`
Commit: `5491709453ff471f95729f8973987e05f993b18e`

---
### `x86_64-linux`

  ❌ 14 packages failed to build:

- dartsim
- librelane
- python313Packages.dartsim
- python313Packages.dicom2nifti
- python313Packages.gdcm
- python313Packages.itk
- python313Packages.ngff-zarr
- python313Packages.multiscale-spatial-image
- python314Packages.dartsim
- python314Packages.dicom2nifti
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.ngff-zarr
- python314Packages.multiscale-spatial-image

  ✅ 135 packages built:

- amazon-ssm-agent
- anki-sync-server
- bonmin
- c3d
- casadi
- appcsxcad
- ants
- csxcad
- elastix
- cloudcompare
- crocoddyl
- aligator
- elmerfem
- ezminc
- gdcm
- haskellPackages.casadi-bindings-internal
- freecad
- ipopt
- itk (itk_5)
- itk_5_2
- howdy
- libamplsolver
- exhibit
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- f3d
- mrtrix
- ndcurves
- bambuddy
- anki
- octavePackages.dicom
- ki-ng
- openems
- openturns
- mnemosyne
- optiland
- nixpkgs-manual
- pagmo2
- paraview
- openfoam
- pcl
- otb
- parmmg
- or-tools
- pinocchio
- openroad
- python313Packages.casadi
- python313Packages.cyipopt
- python313Packages.aligator
- python313Packages.aerosandbox
- python313Packages.example-robot-data
- python313Packages.f3d
- python313Packages.crocoddyl
- python313Packages.antspyx
- python313Packages.fast-simplification
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.gstools
- python313Packages.emsutil
- python313Packages.napari-nifti
- python313Packages.ndcurves
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.opencv4Full
- python313Packages.openturns
- python313Packages.optiland
- python313Packages.neuralfoil
- python313Packages.pinocchio
- python313Packages.ortools
- python313Packages.mim-solvers
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.pygmo
- python313Packages.slothy
- python313Packages.pyotb
- python313Packages.vtk
- python313Packages.mayavi
- python313Packages.pykrige
- python314Packages.casadi
- python314Packages.aerosandbox
- python314Packages.cyipopt
- python314Packages.antspyx
- python314Packages.emerge
- python314Packages.emsutil
- python313Packages.torchio
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.example-robot-data
- python314Packages.crocoddyl
- python314Packages.aligator
- python314Packages.gstools
- python314Packages.f3d
- python313Packages.tsid
- python314Packages.medvol
- python314Packages.napari-nifti
- python314Packages.neuralfoil
- python314Packages.medpy
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.mim-solvers
- python314Packages.pinocchio
- python314Packages.pygmo
- python314Packages.ndcurves
- python314Packages.openturns
- python314Packages.pyradiomics
- python314Packages.pyotb
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.python-csxcad
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- python314Packages.pykrige
- python314Packages.mayavi
- scipopt-scip
- scipopt-ug
- simpleitk
- python314Packages.ortools
- python314Packages.slothy
- rtabmap
- toppra
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- slothy
- vtkWithQt6
- vtk-full
- scipopt-gcg
- vtk_9_6
- python314Packages.torchio
- summoning-pixel-dungeon
- therion

---

Error logs: `x86_64-linux`

dartsim
<pre>[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/SemiImplicitEulerIntegrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
[ 13%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveSolver.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3582: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4425: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

python313Packages.dartsim
<pre>[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveSolver.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Population.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
cc1plus: all warnings being treated as errors
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Problem.cpp.o
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3705: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4548: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

python313Packages.gdcm
<pre>       |                     PyLong_FromLong
[ 98%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestJPEGCodec.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestRAWCodec.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestDICOMDIR.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestWaveform.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestFiducials.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestEncapsulatedDocument.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSpectroscopy.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter.cxx.o
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter2.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestImageChangeTransferSyntax5.cxx.o
[100%] Built target gdcmMEXDTests
[100%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestUIDGenerator2.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMSFFTests
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target gdcmMSFFTests
make: *** [Makefile:169: all] Error 2</pre>

python313Packages.itk
<pre>[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector+vnl_rational-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 39%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkvnl-5.4.so
[ 39%] Built target itkvnl
make: *** [Makefile:159: all] Error 2</pre>

python314Packages.dartsim
<pre>[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/SemiImplicitEulerIntegrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/Lemke.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/lcpsolver/ODELCPSolver.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GenericMultiObjectiveProblem.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/GradientDescentSolver.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveProblem.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/MultiObjectiveSolver.cpp.o
/build/source/dart/optimizer/Function.cpp: In lambda function:
/build/source/dart/optimizer/Function.cpp:132:19: error: implicit capture of &#x27;this&#x27; via &#x27;[=]&#x27; is deprecated in C++20 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-Werror=deprecated8;;]
  132 |   mCostFunction = [=](const Eigen::VectorXd&amp;) {
      |                   ^
/build/source/dart/optimizer/Function.cpp:132:19: note: add explicit &#x27;this&#x27; or &#x27;*this&#x27; capture
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/optimizer/Population.cpp.o
cc1plus: all warnings being treated as errors
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:544: dart/CMakeFiles/dart.dir/optimizer/Function.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3705: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4548: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:949: tests] Error 2</pre>

python314Packages.gdcm
<pre>/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_CSAElement_SetByteStringValue(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:49772:12: error: &#x27;PyString_AsString&#x27; was not declared in this scope
49772 |     arg2 = PyString_AsString(swig_obj[1]);
      |            ^~~~~~~~~~~~~~~~~
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:49776:25: error: &#x27;PyString_Size&#x27; was not declared in this scope; did you mean &#x27;PyMapping_Size&#x27;?
49776 |     Py_ssize_t length = PyString_Size(swig_obj[1]);
      |                         ^~~~~~~~~~~~~
      |                         PyMapping_Size
[100%] Linking CXX executable ../../bin/gdcmscu
[100%] Built target gdcmscu
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_ImageCodec_GetDimensions(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: &#x27;PyInt_FromLong&#x27; was not declared in this scope; did you mean &#x27;PyLong_FromLong&#x27;?
102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make: *** [Makefile:169: all] Error 2</pre>

python314Packages.itk
<pre>[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 38%] Built target ITKCommonSwig
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 39%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkvnl-5.4.so
[ 39%] Built target itkvnl
make: *** [Makefile:159: all] Error 2</pre>
