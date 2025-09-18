From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:15:00 +0000
Message-ID: <444054.c3309527987@nixpkgs.nixlore.dev>
In-Reply-To: <444054@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#issuecomment-3309527987
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444054 --skip-package-regex python312Packages.*`
Commit: `6ec038bf592cbc3c9e1dac5c4bb054f2348aeb6f`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- expliot
- expliot.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- sofa
- xfitter

  :white_check_mark: 331 packages built:

- aligator
- aligator.doc
- ants
- apbs
- appcsxcad
- bonmin
- c3d
- casadi
- ceres-solver
- ceres-solver.dev
- cholmod-extra
- cloudcompare
- crocoddyl
- crocoddyl.doc
- csxcad
- dartsim
- dolfinx
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- g2o
- g2o.debug
- g2o.dev
- gama
- gdcm
- gegl
- gegl.dev
- gegl.devdoc
- getdp
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gklib
- gnome-photos
- gnome-photos.installedTests
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ieda
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- ipopt
- itk (itk_5)
- itk_5_2
- jupyter-all
- kahip
- metis
- mim-solvers
- minc_widgets
- mirtk
- mrtrix
- mumps
- mumps-mpi
- naev
- ndcurves
- ndcurves.doc
- netgen (python313Packages.netgen-mesher)
- octave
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
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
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
- octavePackages.windows
- octavePackages.zeromq
- octopus
- openems
- openmvg
- openmvs
- openturns
- otb
- p4est
- p4est-dbg
- pagmo2
- paraview
- parmmg
- pcl
- petsc
- photonvision
- pinocchio
- pinocchio.doc
- precice
- proxsuite-nlp
- proxsuite-nlp.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cvxopt
- python313Packages.cvxopt.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.cyipopt
- python313Packages.cyipopt.dist
- python313Packages.dartsim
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
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.kahip
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.nanoeigenpy.dev
- python313Packages.nanoeigenpy.doc
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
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
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.openturns
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.petsc4py
- python313Packages.picos
- python313Packages.picos.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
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
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.scikits-odes
- python313Packages.scikits-odes-sundials
- python313Packages.scikits-odes-sundials.dist
- python313Packages.scikits-odes.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.slepc4py
- python313Packages.sleqp
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rtabmap
- sage
- sageWithDoc
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- simpleitk
- slepc
- sleqp
- spral
- suitesparse (suitesparse_5_3)
- suitesparse.dev (suitesparse_5_3.dev)
- suitesparse.doc (suitesparse_5_3.doc)
- sundials
- sundials.examples
- therion
- toppler
- trilinos
- trilinos-mpi
- tsid
- tsid.doc
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt5
- vtkWithQt6
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

---

Error logs: `x86_64-linux`

python313Packages.control
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
control/tests/docstrings_test.py:23: in &lt;module&gt;
    import numpydoc.docscrape as npd
E   ModuleNotFoundError: No module named &#x27;numpydoc&#x27;
___________________ ERROR collecting doc/test_sphinxdocs.py ____________________
ImportError while importing test module &#x27;/build/source/doc/test_sphinxdocs.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
doc/test_sphinxdocs.py:15: in &lt;module&gt;
    import numpydoc.docscrape as npd
E   ModuleNotFoundError: No module named &#x27;numpydoc&#x27;
=========================== short test summary info ============================
ERROR control/tests/docstrings_test.py
ERROR doc/test_sphinxdocs.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 3.08s ===============================</pre>

python313Packages.dipy
<pre>FAILED: [code=1] dipy/denoise/enhancement_kernel.cpython-313-x86_64-linux-gnu.so.p/enhancement_kernel.c
/nix/store/jigf1i6ixbrnijnbq7x1ikvhjggw0v7m-python3.13-cython-3.1.2/bin/cython -3 --fast-fail --warning-errors --output-file dipy/denoise/enhancement_kernel.cpython-313-x86_64-linux-gnu.so.p/enhancement_kernel.c --include-dir /build/source/.mesonpy-pysjaxem/dipy ../dipy/denoise/enhancement_kernel.pyx

Error compiling Cython file:
------------------------------------------------------------
...
        rng = np.random.default_rng()

        if isinstance(orientations, Sphere):
            # use the sphere defined by the user
            sphere = orientations
        elif isinstance(orientations, (int, long, float)):
                                            ^
------------------------------------------------------------

/build/source/dipy/denoise/enhancement_kernel.pyx:81:44: undeclared name not builtin: long
[40/123] Generating &#x27;dipy/align/vector_fields.cpython-313-x86_64-linux-gnu.so.p/vector_fields.c&#x27;iterion.c&#x27;c&#x27;ction_getter.c&#x27;[K
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.scikit-survival
<pre>dependency /nix/store/xq23bm8sim4q9jbmb1dbfmwg9hrjwpkj-python3.13-numpy-2.3.2/lib/python3.13/site-packages/numpy/_core/include/numpy/arrayobject.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xq23bm8sim4q9jbmb1dbfmwg9hrjwpkj-python3.13-numpy-2.3.2/lib/python3.13/site-packages/numpy/_core/include/numpy/arrayscalars.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xq23bm8sim4q9jbmb1dbfmwg9hrjwpkj-python3.13-numpy-2.3.2/lib/python3.13/site-packages/numpy/_core/include/numpy/ndarrayobject.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xq23bm8sim4q9jbmb1dbfmwg9hrjwpkj-python3.13-numpy-2.3.2/lib/python3.13/site-packages/numpy/_core/include/numpy/ndarraytypes.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xq23bm8sim4q9jbmb1dbfmwg9hrjwpkj-python3.13-numpy-2.3.2/lib/python3.13/site-packages/numpy/_core/include/numpy/ufuncobject.h won&#x27;t be automatically included in the manifest: the path must be relative
reading manifest file &#x27;scikit_survival.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;doc/_build&#x27;
no previously-included directories found matching &#x27;doc/api/generated&#x27;
warning: no previously-included files matching &#x27;__pycache__&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;.ipynb_checkpoints&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.py[oc]&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.bak&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.swp&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*~&#x27; found anywhere in distribution
adding license file &#x27;COPYING&#x27;
writing manifest file &#x27;scikit_survival.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
        scikit-learn~=1.6.1; python_version &lt;= &quot;3.13&quot;</pre>

sofa
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

-- Adding plugin MultiThreading
-- Adding plugin SofaMatrix
CMake Warning at Sofa/framework/Config/cmake/Modules/Findmetis.cmake:54 (message):
  metis version 5.2.1 found in
  /nix/store/06ah132ckg3jadqg84rqav02qsiwpxvy-metis-5.2.1/include, but exact
  version 5.1.0 is required
Call Stack (most recent call first):
  Sofa/framework/Config/cmake/Modules/Findmetis.cmake:83 (_metis_check_version)
  applications/plugins/SofaMatrix/CMakeLists.txt:11 (find_package)

CMake Error at applications/plugins/SofaMatrix/CMakeLists.txt:21 (message):
  SofaMatrix: DEPENDENCY metis NOT FOUND.  SOFA_ALLOW_FETCH_DEPENDENCIES is
  OFF and thus cannot be fetched.  Install metis (version=5.1.0), or enable
  SOFA_ALLOW_FETCH_DEPENDENCIES to fix this issue.

-- Configuring incomplete, errors occurred!</pre>
