From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.14.19 -> 3.14.20
Date: Wed, 09 Sep 2026 09:49:17 +0000
Message-ID: <560715.c5599897957@nixpkgs.nixlore.dev>
In-Reply-To: <560715@nixpkgs.nixlore.dev>
References: <560715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560715#issuecomment-5599897957
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560715`
Commit: `98e931f5c8c891730ee74605357f537bfadaec08`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cloudcompare
- vtk_9_6

  :white_check_mark: 130 packages built:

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
- python314Packages.pinocchio
- python314Packages.pygmo
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.tsid
- python314Packages.vtk
- qcsxcad
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- therion
- toppra
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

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
