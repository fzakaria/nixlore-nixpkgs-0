From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipopt: add meta.changelog
Date: Thu, 10 Sep 2026 00:23:29 +0000
Message-ID: <561549.c5610696792@nixpkgs.nixlore.dev>
In-Reply-To: <561549@nixpkgs.nixlore.dev>
References: <561549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561549#issuecomment-5610696792
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561549`
Commit: `f9c808b2fd2e110817eef96f7f87a1a173087f4b`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cloudcompare
- librelane
- openroad
- vtk_9_6

  :white_check_mark: 134 packages built:

- aligator
- ants
- appcsxcad
- bambuddy
- bonmin
- c3d
- casadi
- crocoddyl
- csxcad
- dartsim
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdcm
- haskellPackages.casadi-bindings-internal
- howdy
- ipopt
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- ndcurves
- octavePackages.dicom
- openems
- openturns
- optiland
- or-tools
- otb
- pagmo2
- paraview
- parmmg
- pcl
- pinocchio
- python313Packages.aerosandbox
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.cyipopt
- python313Packages.dartsim
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.example-robot-data
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.mim-solvers
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ndcurves
- python313Packages.neuralfoil
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.openturns
- python313Packages.optiland
- python313Packages.ortools
- python313Packages.pinocchio
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.slothy
- python313Packages.torchio
- python313Packages.tsid
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.cyipopt
- python314Packages.dartsim
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.example-robot-data
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.mim-solvers
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ndcurves
- python314Packages.neuralfoil
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.openturns
- python314Packages.optiland
- python314Packages.ortools
- python314Packages.pinocchio
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.slothy
- python314Packages.torchio
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- slothy
- therion
- toppra
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

cloudcompare
<pre>/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:114: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

openroad
<pre>
7627/7631 Test #7630: openroad.write_db.tcl ................................................***Failed    0.81 sec
Directory: /build/source/test
Results Directory: results
Command: /build/source/build/bin/openroad -no_splash -no_init -exit write_db.tcl
[INFO ODB-0227] LEF file: sky130hd/sky130hd.tlef, created 13 layers, 25 vias
[INFO ODB-0227] LEF file: sky130hd/sky130_fd_sc_hd_merged.lef, created 437 library cells
Error: write_db.tcl, 15 /bin/sh: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): No such file or directory
[…]
module_graph                                   =  18.69 sec*proc (110 tests)
module_liberty                                 = 170.98 sec*proc (1065 tests)
module_network                                 =  17.89 sec*proc (604 tests)
module_parasitics                              =  65.13 sec*proc (216 tests)
module_power                                   =  54.38 sec*proc (93 tests)
module_sdc                                     =  48.80 sec*proc (909 tests)
module_sdf                                     =  50.30 sec*proc (125 tests)
module_search                                  = 194.12 sec*proc (1881 tests)
module_spice                                   =   9.33 sec*proc (135 tests)
module_util                                    =   6.11 sec*proc (258 tests)
module_verilog                                 =  82.23 sec*proc (318 tests)
tcl                                            = 152.16 sec*proc (312 tests)

Total Test time (real) = 1150.88 sec

The following tests FAILED:
	181 - odb.write_def58_gzip.tcl (Failed)                 IntegrationTest tcl odb log_compare
	7630 - openroad.write_db.tcl (Failed)                    IntegrationTest tcl openroad log_compare
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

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
  /nix/store/lis3yvv1hkn71ixli5908vq05vyafszj-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
