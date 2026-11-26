From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: do not build GraphBLAS, LAGraph and Mongoose
Date: Thu, 26 Nov 2026 21:55:48 +0000
Message-ID: <592560.c7204196528@nixpkgs.nixlore.dev>
In-Reply-To: <592560@nixpkgs.nixlore.dev>
References: <592560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592560#issuecomment-7204196528
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592560 --extra-nixpkgs-config '{ allowBroken = false; }' --skip-package-regex .*(torchWithRocm|opensplatWithRocm).*`
Commit: `8f4a89eef685ea2cf23b6542e7a5382bc5abc198`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 13 packages failed to build:

- python313Packages.dicom2nifti
- python313Packages.firedrake
- python313Packages.gdcm
- python313Packages.itk
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python314Packages.dicom2nifti
- python314Packages.firedrake
- python314Packages.gdcm
- python314Packages.itk
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.pepit

  :white_check_mark: 272 packages built:

- aligator
- ants
- apbs
- appcsxcad
- bambuddy
- blender
- blender-oneapi
- blendfarm
- c3d
- casadi
- ceres-solver
- cholmod-extra
- cloudcompare
- coal
- colmap
- colmapWithCuda
- crocoddyl
- csxcad
- dolfinx
- eiquadprog
- elastix
- elmerfem
- example-robot-data
- exhibit
- ezminc
- f3d
- freecad
- g2o
- gama
- gdcm
- gegl
- getdp
- gimp
- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- haskellPackages.casadi-bindings-internal
- howdy
- itk
- itk_5_2
- jrl-cmakemodules
- jupyter-all
- linux-enable-ir-emitter
- mim-solvers
- minc_widgets
- mirtk
- mrtrix
- naev
- ndcurves
- nixpkgs-manual
- novalist
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.datatypes
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.zeromq
- openems
- openfoam
- openmvg
- openmvs
- openturns
- optiland
- otb
- ouster-cli
- ouster-sdk
- paraview
- parmmg
- pcl
- petsc
- pflotran
- photonvision
- pinocchio
- precice
- proxsuite
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.amd-aiter
- python313Packages.brax
- python313Packages.casadi
- python313Packages.coal
- python313Packages.control
- python313Packages.crocoddyl
- python313Packages.cvxopt
- python313Packages.cvxpy
- python313Packages.eigenpy
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.evosax
- python313Packages.example-robot-data
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.gstools
- python313Packages.jaxopt
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.napari-nifti
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.opencv4Full
- python313Packages.opensfm
- python313Packages.openturns
- python313Packages.optiland
- python313Packages.osqp
- python313Packages.ouster-sdk
- python313Packages.pepit
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.picos
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.pykrige
- python313Packages.pyotb
- python313Packages.pyprecice
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.qpsolvers
- python313Packages.qutip
- python313Packages.scikit-survival
- python313Packages.scikits-odes
- python313Packages.scikits-odes-sundials
- python313Packages.simpleitk
- python313Packages.slepc4py
- python313Packages.sleqp
- python313Packages.torchio
- python313Packages.tsid
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.amd-aiter
- python314Packages.brax
- python314Packages.casadi
- python314Packages.coal
- python314Packages.control
- python314Packages.crocoddyl
- python314Packages.cvxopt
- python314Packages.cvxpy
- python314Packages.eigenpy
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.evosax
- python314Packages.example-robot-data
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.gstools
- python314Packages.jaxopt
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.napari-nifti
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.opencv4Full
- python314Packages.opensfm
- python314Packages.openturns
- python314Packages.optiland
- python314Packages.osqp
- python314Packages.ouster-sdk
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.picos
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.pyprecice
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.qpsolvers
- python314Packages.qutip
- python314Packages.scikit-survival
- python314Packages.scikits-odes
- python314Packages.scikits-odes-sundials
- python314Packages.simpleitk
- python314Packages.slepc4py
- python314Packages.sleqp
- python314Packages.torchio
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- qgv
- rocmPackages.hipsolver
- rtabmap
- sage
- sageWithDoc
- simpleitk
- slepc
- sleqp
- suitesparse
- suitesparse-lagraph
- sundials
- therion
- toppra
- trilinos
- trilinos-mpi
- tsid
- vacask
- vpv
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- xapp-thumbnailers
- xfitter
- xyce
- xyce-parallel

---

Error logs: `x86_64-linux`

python313Packages.firedrake
<pre>E   ImportError: /nix/store/ndpbindbng4h4zvskkbhzigpxfalqj5g-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.13s
ERROR: found no collectors for /nix/store/ndpbindbng4h4zvskkbhzigpxfalqj5g-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/ndpbindbng4h4zvskkbhzigpxfalqj5g-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/ndpbindbng4h4zvskkbhzigpxfalqj5g-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ndpbindbng4h4zvskkbhzigpxfalqj5g-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python313Packages.gdcm
<pre>/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: &#x27;PyInt_FromLong&#x27; was not declared in this scope; did you mean &#x27;PyLong_FromLong&#x27;?
102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser2.cxx.o
[ 97%] Linking CXX executable ../../../bin/gdcm2vtk
[ 97%] Built target gdcm2vtk
[ 97%] Building CXX object Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmPythonFilter.cxx.o
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser3.cxx.o
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestSCUValidation.cxx.o
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
[ 98%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[ 98%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python313Packages.itk
<pre>[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_qr+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_qr+vcl_complex+float--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_scatter_3x3+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_scatter_3x3+float-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+float-.cxx.o
[ 40%] Built target ITKCommonSwig
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+vcl_complex+float--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+float-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+vcl_complex+float--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_fixed+double.allsizes-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_fixed+float.allsizes-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_symmetric_eigensystem+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_symmetric_eigensystem+float-.cxx.o
[ 41%] Linking CXX shared library ../../../../../../../../Wrapping/Generators/Python/itk/libitkvnl_algo-5.4.so
[ 41%] Built target itkvnl_algo
make: *** [Makefile:159: all] Error 2</pre>

python314Packages.firedrake
<pre>E   ImportError: /nix/store/skr5wj8mwfln1f791yvz7zgha4g22n5a-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.17s
ERROR: found no collectors for /nix/store/skr5wj8mwfln1f791yvz7zgha4g22n5a-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/skr5wj8mwfln1f791yvz7zgha4g22n5a-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/skr5wj8mwfln1f791yvz7zgha4g22n5a-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/skr5wj8mwfln1f791yvz7zgha4g22n5a-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python314Packages.gdcm
<pre>102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[ 97%] Linking CXX executable ../../../bin/gdcm2vtk
[ 97%] Built target gdcm2vtk
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser2.cxx.o
[ 97%] Building CXX object Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmPythonFilter.cxx.o
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser3.cxx.o
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 97%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestSCUValidation.cxx.o
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[ 98%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
[ 98%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[ 98%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python314Packages.itk
<pre>[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_qr+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_qr+vcl_complex+float--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_scatter_3x3+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_scatter_3x3+float-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+float-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd+vcl_complex+float--.cxx.o
[ 40%] Built target ITKCommonSwig
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+float-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+vcl_complex+double--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_economy+vcl_complex+float--.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_fixed+double.allsizes-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_svd_fixed+float.allsizes-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_symmetric_eigensystem+double-.cxx.o
[ 40%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/algo/CMakeFiles/itkvnl_algo.dir/Templates/vnl_symmetric_eigensystem+float-.cxx.o
[ 41%] Linking CXX shared library ../../../../../../../../Wrapping/Generators/Python/itk/libitkvnl_algo-5.4.so
[ 41%] Built target itkvnl_algo
make: *** [Makefile:159: all] Error 2</pre>

python314Packages.pepit
<pre>tests/test_constraints.py: 7 warnings
tests/test_examples.py: 4 warnings
tests/test_pep.py: 1 warning
  /build/source/PEPit/wrappers/cvxpy_wrapper.py:297: UserWarning: Solution may be inaccurate. Try another solver, adjusting the solver settings, or solve with verbose=True for more information.
    self.prob.solve(**kwargs)

tests/test_examples.py::TestExamplesCVXPY::test_gradient_descent_silver_stepsize_convex
tests/test_examples.py::TestExamplesMosek::test_gradient_descent_silver_stepsize_convex
  /build/source/PEPit/examples/unconstrained_convex_minimization/gradient_descent_silver_stepsize_convex.py:96: UserWarning: Silver step-size strategy is only defined when n is a power of 2 minus 1. The provided input n is not a power of 2 minus 1. n is reset as the largest acceptable value smaller than the provided one.
    warnings.warn(&quot;Silver step-size strategy is only defined when n is a power of 2 minus 1.&quot;

tests/test_examples.py::TestExamplesCVXPY::test_gradient_descent_silver_stepsize_strongly_convex
tests/test_examples.py::TestExamplesMosek::test_gradient_descent_silver_stepsize_strongly_convex
  /build/source/PEPit/examples/unconstrained_convex_minimization/gradient_descent_silver_stepsize_strongly_convex.py:101: UserWarning: Silver step-size strategy is optimally designed when n is a power of 2. The provided input n is not a power of 2. We decompose n as sum_k 2^k and recursely use sequences of stepsizes of length 2^k.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_psd_matrix.py::TestPSDMatrix::test_eval_dual - AssertionError: np.float64(2.577004859321859e-06) != 0 within 7 places (np....
==== 1 failed, 295 passed, 12 deselected, 91 warnings in 233.68s (0:03:53) =====</pre>

---

I don't think any of the failures are caused by this PR:
- python313Packages.firedrake: https://hydra.nixos.org/build/354591565/log
- python314Packages.firedrake: https://hydra.nixos.org/build/354625442/log
- python313Packages.gdcm: https://hydra.nixos.org/build/355489688/log
- python314Packages.gdcm: https://hydra.nixos.org/build/355490151/log
- python313Packages.itk: https://hydra.nixos.org/build/355489722/log
- python314Packages.itk: https://hydra.nixos.org/build/355490185/log
- python31{3,4}Packages.dicom2nifti: dependency `gdcm` fails on master
- python31{3,4}Packages.ngff-zarr: dependency `itk` fails on master
- python31{3,4}Packages.multiscale-spatial-image: dependency `itk` fails on master
- python314Packages.pepit: flaky numerical tolerance check in `test_eval_dual` (it passed on a rebuild)
