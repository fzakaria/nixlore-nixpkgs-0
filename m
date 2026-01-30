From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Fri, 30 Jan 2026 18:00:56 +0000
Message-ID: <485208.c3824964466@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#issuecomment-3824964466
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485208 --extra-nixpkgs-config '{
  allowAliases = false;
  allowBroken = false;
  allowUnfree = false;
}'`
Commit: `32cdd90b9e07faf1756e69985adc9884bc6d022a`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- minc_widgets
- naev
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.scikits-odes
- python313Packages.scikits-odes.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.scikits-odes
- python314Packages.scikits-odes.dist
- sage
- sageWithDoc

  :white_check_mark: 371 packages built:

- aligator
- aligator.doc
- ants
- apbs
- appcsxcad
- c3d
- casadi
- ceres-solver
- ceres-solver.dev
- cloudcompare
- colmap
- crocoddyl
- crocoddyl.doc
- csxcad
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
- gimp
- gimp-with-plugins
- gimp-with-plugins.man
- gimp.dev
- gimp.devdoc
- gimp.man
- gimp2
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2.dev
- gimp2.man
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gnome-photos
- gnome-photos.installedTests
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- howdy
- itk
- itk_5_2
- jupyter-all
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- ndcurves
- ndcurves.doc
- nixpkgs-manual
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
- openems
- openmvg
- openmvs
- opensplatWithRocm
- openturns
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- petsc
- photonvision
- pinocchio
- pinocchio.doc
- precice
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.casadi
- python313Packages.control
- python313Packages.control.dist
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cvxopt
- python313Packages.cvxopt.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.itk
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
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
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.openturns
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.picos
- python313Packages.picos.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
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
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.scikits-odes-sundials
- python313Packages.scikits-odes-sundials.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.slepc4py
- python313Packages.sleqp
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.casadi
- python314Packages.control
- python314Packages.control.dist
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.cvxopt
- python314Packages.cvxopt.dist
- python314Packages.cvxpy
- python314Packages.cvxpy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.itk
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.nanoeigenpy.dev
- python314Packages.nanoeigenpy.doc
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.openturns
- python314Packages.osqp
- python314Packages.osqp.dist
- python314Packages.pepit
- python314Packages.pepit.dist
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.petsctools.dist
- python314Packages.picos
- python314Packages.picos.dist
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyprecice
- python314Packages.pyprecice.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.qpsolvers
- python314Packages.qpsolvers.dist
- python314Packages.qutip
- python314Packages.qutip.dist
- python314Packages.scikit-survival
- python314Packages.scikit-survival.dist
- python314Packages.scikits-odes-sundials
- python314Packages.scikits-odes-sundials.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.slepc4py
- python314Packages.sleqp
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rocmPackages.hipsolver
- rtabmap
- simpleitk
- slepc
- sleqp
- suitesparse
- suitesparse.dev
- sundials
- sundials.examples
- therion
- toppler
- trilinos
- trilinos-mpi
- tsid
- tsid.doc
- vpv
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- xapp-thumbnailers
- xfitter
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

---

Error logs: `x86_64-linux`

naev
<pre>                                        header_deps + d_generated_deps + fortran_order_deps,
                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                        fortran_inc_args)
                                        ^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3123, in generate_single_compile
    commands += self._generate_single_compile_target_args(target, compiler)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3019, in _generate_single_compile_target_args
    commands = self.generate_basic_compiler_args(target, compiler)
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/backends.py&quot;, line 932, in generate_basic_compiler_args
    commands += compiler.get_option_std_args(target, self.environment, target.subproject)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py&quot;, line 517, in get_option_std_args
    assert isinstance(std, str)
           ~~~~~~~~~~^^^^^^^^^^
AssertionError

ERROR: Unhandled python exception

    This is a Meson bug and should be reported!</pre>

python313Packages.opensfm
<pre>    return hook(config_settings)
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 54, in build_c_extension
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-j32&#x27;]&#x27; returned non-zero exit status 2.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.opensfm
<pre>    return hook(config_settings)
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 54, in build_c_extension
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-j32&#x27;]&#x27; returned non-zero exit status 2.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485208 --extra-nixpkgs-config '{
  allowAliases = false;
  allowUnfree = false;
  allowBroken = false;
  allowUnfreePredicate = (import <nixpkgs> { })._cuda.lib.allowUnfreeCudaPredicate;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
  cudaSupport = true;
}'`
Commit: `32cdd90b9e07faf1756e69985adc9884bc6d022a`

---
### `x86_64-linux`

  :x: 101 packages failed to build:

- dolfinx
- g2o
- g2o.debug
- g2o.dev
- gama
- getdp
- minc_widgets
- naev
- openmvg
- openmvs
- petsc
- precice
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.cvxopt
- python313Packages.cvxopt.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.mim-solvers
- python313Packages.nanoeigenpy
- python313Packages.nanoeigenpy.dev
- python313Packages.nanoeigenpy.doc
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.picos
- python313Packages.picos.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.scikits-odes
- python313Packages.scikits-odes.dist
- python313Packages.slepc4py
- python314Packages.blackjax
- python314Packages.blackjax.dist
- python314Packages.control
- python314Packages.control.dist
- python314Packages.cvxopt
- python314Packages.cvxopt.dist
- python314Packages.cvxpy
- python314Packages.cvxpy.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.jaxopt
- python314Packages.jaxopt.dist
- python314Packages.mim-solvers
- python314Packages.nanoeigenpy
- python314Packages.nanoeigenpy.dev
- python314Packages.nanoeigenpy.doc
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.osqp
- python314Packages.osqp.dist
- python314Packages.pepit
- python314Packages.pepit.dist
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.petsctools.dist
- python314Packages.picos
- python314Packages.picos.dist
- python314Packages.pyprecice
- python314Packages.pyprecice.dist
- python314Packages.qpsolvers
- python314Packages.qpsolvers.dist
- python314Packages.qutip
- python314Packages.qutip.dist
- python314Packages.scikit-survival
- python314Packages.scikit-survival.dist
- python314Packages.scikits-odes
- python314Packages.scikits-odes.dist
- python314Packages.slepc4py
- rtabmap
- sage
- sageWithDoc
- slepc
- xfitter

  :white_check_mark: 283 packages built:

- aligator
- aligator.doc
- ants
- apbs
- appcsxcad
- c3d
- casadi
- ceres-solver
- ceres-solver.dev
- cloudcompare
- colmap (colmapWithCuda)
- crocoddyl
- crocoddyl.doc
- csxcad
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- gegl
- gegl.dev
- gegl.devdoc
- gimp
- gimp-with-plugins
- gimp-with-plugins.man
- gimp.dev
- gimp.devdoc
- gimp.man
- gimp2
- gimp2-with-plugins
- gimp2-with-plugins.man
- gimp2.dev
- gimp2.man
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gnome-photos
- gnome-photos.installedTests
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- howdy
- itk
- itk_5_2
- jupyter-all
- linux-enable-ir-emitter
- mim-solvers
- mirtk
- mrtrix
- ndcurves
- ndcurves.doc
- nixpkgs-manual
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
- openems
- openturns
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- photonvision
- pinocchio
- pinocchio.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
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
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.openturns
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scikits-odes-sundials
- python313Packages.scikits-odes-sundials.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.sleqp
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.openturns
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.scikits-odes-sundials
- python314Packages.scikits-odes-sundials.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.sleqp
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rocmPackages.hipsolver
- simpleitk
- sleqp
- suitesparse
- suitesparse.dev
- sundials
- sundials.examples
- therion
- toppler
- trilinos
- trilinos-mpi
- tsid
- tsid.doc
- vpv
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- xapp-thumbnailers
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

---

Error logs: `x86_64-linux`

g2o
<pre>  522 |     virtual Vertex* createVertex(int) { return nullptr; }
      |                     ^~~~~~~~~~~~
/build/source/g2o/core/base_fixed_sized_edge.h:220:29: note:   by &#x27;g2o::OptimizableGraph::Vertex* g2o::BaseFixedSizedEdge&lt;D, E, VertexTypes&gt;::createVertex(int, CtorArgs ...) [with CtorArgs = {CtorArgs ...}; int D = 3; E = Eigen::Matrix&lt;double, 3, 1&gt;; VertexTypes = {g2o::VertexSE3Expmap}]&#x27;
  220 |   OptimizableGraph::Vertex* createVertex(int i, CtorArgs... args) {
      |                             ^~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:1625: g2o/solvers/cholmod/CMakeFiles/solver_cholmod.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 83%] Linking CXX shared library ../../../lib/libg2o_solver_dense.so
[ 84%] Linking CXX shared library ../../../lib/libg2o_solver_csparse.so
[ 84%] Built target solver_dense
[ 84%] Built target solver_csparse
[ 85%] Linking CXX shared library ../../../lib/libg2o_solver_eigen.so
[ 85%] Linking CXX shared library ../../../lib/libg2o_types_sba.so
[ 85%] Built target solver_eigen
[ 86%] Linking CXX shared library ../../../lib/libg2o_solver_pcg.so
[ 87%] Linking CXX shared library ../../../lib/libg2o_types_slam3d_addons.so
[ 87%] Built target types_sba
[ 87%] Built target solver_pcg
[ 87%] Built target types_slam3d_addons
make: *** [Makefile:156: all] Error 2</pre>

gama
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/gama-local/test-suite.log
Please report to bug-gama@gnu.org
============================================================================
make[5]: *** [Makefile:792: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/build/gama-2.28/tests/gama-local&#x27;
make[4]: *** [Makefile:900: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/build/gama-2.28/tests/gama-local&#x27;
make[3]: *** [Makefile:1109: check-am] Error 2
make[3]: Leaving directory &#x27;/build/gama-2.28/tests/gama-local&#x27;
make[2]: *** [Makefile:679: check-recursive] Error 1
make[2]: Leaving directory &#x27;/build/gama-2.28/tests/gama-local&#x27;
make[1]: *** [Makefile:347: check-recursive] Error 1
make[1]: Leaving directory &#x27;/build/gama-2.28/tests&#x27;
make: *** [Makefile:384: check-recursive] Error 1</pre>

naev
<pre>                                        header_deps + d_generated_deps + fortran_order_deps,
                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                        fortran_inc_args)
                                        ^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3123, in generate_single_compile
    commands += self._generate_single_compile_target_args(target, compiler)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3019, in _generate_single_compile_target_args
    commands = self.generate_basic_compiler_args(target, compiler)
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/backends.py&quot;, line 932, in generate_basic_compiler_args
    commands += compiler.get_option_std_args(target, self.environment, target.subproject)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k9dmwf87kz9s32h554j0gc88g4wn4bzs-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py&quot;, line 517, in get_option_std_args
    assert isinstance(std, str)
           ~~~~~~~~~~^^^^^^^^^^
AssertionError

ERROR: Unhandled python exception

    This is a Meson bug and should be reported!</pre>

openmvg
<pre>      |                                    ^~~~~~
/nix/store/va7aw688kh63rssi5xq7wkcy23m0vrrj-libtiff-4.7.1-dev/include/tiff.h:86:38: note: declared here
   86 | typedef TIFF_MSC_DEPRECATED uint32_t uint32 TIFF_GCC_DEPRECATED;
      |                                      ^~~~~~
/build/source/src/openMVG/image/image_io.cpp:625:49: warning: &#x27;uint8&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  625 |     if (TIFFWriteScanline(tiff,(tdata_t)(((uint8*)(&amp;ptr[0]))+depth*w*y),y)&lt;0) {
      |                                                 ^
/nix/store/va7aw688kh63rssi5xq7wkcy23m0vrrj-libtiff-4.7.1-dev/include/tiff.h:80:37: note: declared here
   80 | typedef TIFF_MSC_DEPRECATED uint8_t uint8 TIFF_GCC_DEPRECATED;
      |                                     ^~~~~
[ 47%] Linking CXX shared library ../../Linux-x86_64-Release/libopenMVG_image.so
[ 47%] Built target openMVG_image
[ 47%] Building CXX object openMVG/linearProgramming/CMakeFiles/openMVG_linearProgramming.dir/linearProgrammingOSI_X.cpp.o
/build/source/src/openMVG/linearProgramming/linearProgrammingOSI_X.cpp:12:10: fatal error: CoinPackedVector.hpp: No such file or directory
   12 | #include &quot;CoinPackedVector.hpp&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [openMVG/linearProgramming/CMakeFiles/openMVG_linearProgramming.dir/build.make:79: openMVG/linearProgramming/CMakeFiles/openMVG_linearProgramming.dir/linearProgrammingOSI_X.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1763: openMVG/linearProgramming/CMakeFiles/openMVG_linearProgramming.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

openmvs
<pre>-- Can&#x27;t find BreakPad. Continuing without it.
CMake Warning (dev) at CMakeLists.txt:187 (FIND_PACKAGE):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/a3028lac5bbki9bw5krcfqnsr8564g1l-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version &quot;1.87.0&quot;) found components: iostreams program_options system serialization missing components: python3
-- Found Eigen3: /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3 (Required is at least version &quot;2.91.0&quot;)
-- Eigen 3.4.1 found (include: /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3)
CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDAToolkit.cmake:890 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
Call Stack (most recent call first):
  /nix/store/46w35f50k1qqgpm2na1mc0ip760wbpqb-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/46w35f50k1qqgpm2na1mc0ip760wbpqb-opencv-4.13.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  CMakeLists.txt:212 (FIND_PACKAGE)

-- Configuring incomplete, errors occurred!</pre>

petsc
<pre>TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
TESTING: check from config.libraries(config/BuildSystem/config/libraries.py:186)
TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
TESTING: check from config.libraries(config/BuildSystem/config/libraries.py:186)
TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
TESTING: check from config.libraries(config/BuildSystem/config/libraries.py:186)
TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
TESTING: check from config.libraries(config/BuildSystem/config/libraries.py:186)
TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
*********************************************************************************************
           UNABLE to CONFIGURE with GIVEN OPTIONS (see configure.log for details):
---------------------------------------------------------------------------------------------
  Unable to find suitesparse in default locations!
  Perhaps you can specify with --with-suitesparse-dir=&lt;directory&gt;
  If you do not want SuiteSparse, then give --with-suitesparse=0
  You might also consider using --download-suitesparse instead
*********************************************************************************************

</pre>

python313Packages.cvxopt
<pre>      |             ^
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c src/C/sparse.c -o build/temp.linux-x86_64-cpython-313/src/C/sparse.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/src/C/base.o build/temp.linux-x86_64-cpython-313/src/C/dense.o build/temp.linux-x86_64-cpython-313/src/C/sparse.o -L/usr/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -lm -llapack -lblas -o build/lib.linux-x86_64-cpython-313/cvxopt/base.cpython-313-x86_64-linux-gnu.so
building &#x27;blas&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c src/C/blas.c -o build/temp.linux-x86_64-cpython-313/src/C/blas.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/src/C/blas.o -L/usr/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -lblas -o build/lib.linux-x86_64-cpython-313/cvxopt/blas.cpython-313-x86_64-linux-gnu.so
building &#x27;lapack&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c src/C/lapack.c -o build/temp.linux-x86_64-cpython-313/src/C/lapack.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/src/C/lapack.o -L/usr/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -llapack -lblas -o build/lib.linux-x86_64-cpython-313/cvxopt/lapack.cpython-313-x86_64-linux-gnu.so
building &#x27;umfpack&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c src/C/umfpack.c -o build/temp.linux-x86_64-cpython-313/src/C/umfpack.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/src/C/umfpack.o -L/nix/store/figsarkwa2n75cwlmkc7mcvc3blpk791-suitesparse-7.12.1/lib -L/usr/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -lumfpack -lcholmod -lamd -lcolamd -lsuitesparseconfig -llapack -lblas -lrt -o build/lib.linux-x86_64-cpython-313/cvxopt/umfpack.cpython-313-x86_64-linux-gnu.so
building &#x27;cholmod&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c src/C/cholmod.c -o build/temp.linux-x86_64-cpython-313/src/C/cholmod.o
In file included from src/C/cholmod.c:26:
/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/cholmod.h:474:10: fatal error: cublas_v2.h: No such file or directory
  474 | #include &lt;cublas_v2.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
error: command &#x27;/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1</pre>

python313Packages.nanoeigenpy
<pre>[ 89%] Building CXX object CMakeFiles/nanoeigenpy.dir/src/module.cpp.o
/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/g++ -Dnanoeigenpy_EXPORTS -I/build/source/build -I/build/source/build/include -I/build/source/include -isystem /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -isystem /nix/store/pli8c39s5nfim1a34xjidqz6v28n8jgi-python3.13-nanobind-2.10.2/lib/python3.13/site-packages/nanobind/include -isystem /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3 -isystem /nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/suitesparse -Wno-long-long -Wall -Wextra -Wcast-align  -Wformat -Wwrite-strings   -O3 -DNDEBUG -fPIC -fvisibility=hidden -fno-stack-protector -Os -ffunction-sections -fdata-sections -MD -MT CMakeFiles/nanoeigenpy.dir/src/module.cpp.o -MF CMakeFiles/nanoeigenpy.dir/src/module.cpp.o.d -o CMakeFiles/nanoeigenpy.dir/src/module.cpp.o -c /build/source/src/module.cpp
In file included from /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3/Eigen/CholmodSupport:16,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp:7,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-decomposition.hpp:6,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-simplicial-llt.hpp:6,
                 from /build/source/include/nanoeigenpy/decompositions.hpp:33,
                 from /build/source/src/module.cpp:5:
/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/suitesparse/cholmod.h:474:10: fatal error: cublas_v2.h: No such file or directory
  474 | #include &lt;cublas_v2.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/nanoeigenpy.dir/build.make:82: CMakeFiles/nanoeigenpy.dir/src/module.cpp.o] Error 1
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:2395: CMakeFiles/nanoeigenpy.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source/build&#x27;
[ 89%] Built target nanobind-testing
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

python313Packages.opensfm
<pre>    return hook(config_settings)
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 54, in build_c_extension
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-j32&#x27;]&#x27; returned non-zero exit status 2.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.cvxopt
<pre>      |             ^
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -c src/C/sparse.c -o build/temp.linux-x86_64-cpython-314/src/C/sparse.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-314/src/C/base.o build/temp.linux-x86_64-cpython-314/src/C/dense.o build/temp.linux-x86_64-cpython-314/src/C/sparse.o -L/usr/lib -L/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib -lm -llapack -lblas -o build/lib.linux-x86_64-cpython-314/cvxopt/base.cpython-314-x86_64-linux-gnu.so
building &#x27;blas&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -c src/C/blas.c -o build/temp.linux-x86_64-cpython-314/src/C/blas.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-314/src/C/blas.o -L/usr/lib -L/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib -lblas -o build/lib.linux-x86_64-cpython-314/cvxopt/blas.cpython-314-x86_64-linux-gnu.so
building &#x27;lapack&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -c src/C/lapack.c -o build/temp.linux-x86_64-cpython-314/src/C/lapack.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-314/src/C/lapack.o -L/usr/lib -L/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib -llapack -lblas -o build/lib.linux-x86_64-cpython-314/cvxopt/lapack.cpython-314-x86_64-linux-gnu.so
building &#x27;umfpack&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include -I/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -c src/C/umfpack.c -o build/temp.linux-x86_64-cpython-314/src/C/umfpack.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-314/src/C/umfpack.o -L/nix/store/figsarkwa2n75cwlmkc7mcvc3blpk791-suitesparse-7.12.1/lib -L/usr/lib -L/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib -lumfpack -lcholmod -lamd -lcolamd -lsuitesparseconfig -llapack -lblas -lrt -o build/lib.linux-x86_64-cpython-314/cvxopt/umfpack.cpython-314-x86_64-linux-gnu.so
building &#x27;cholmod&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include -I/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -c src/C/cholmod.c -o build/temp.linux-x86_64-cpython-314/src/C/cholmod.o
In file included from src/C/cholmod.c:26:
/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/cholmod.h:474:10: fatal error: cublas_v2.h: No such file or directory
  474 | #include &lt;cublas_v2.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
error: command &#x27;/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1</pre>

python314Packages.nanoeigenpy
<pre>[ 89%] Building CXX object CMakeFiles/nanoeigenpy.dir/src/module.cpp.o
/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/g++ -Dnanoeigenpy_EXPORTS -I/build/source/build -I/build/source/build/include -I/build/source/include -isystem /nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/include/python3.14 -isystem /nix/store/9wj4k4nrmxr5468h54c26vlq6jbz22ir-python3.14-nanobind-2.10.2/lib/python3.14/site-packages/nanobind/include -isystem /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3 -isystem /nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/suitesparse -Wno-long-long -Wall -Wextra -Wcast-align  -Wformat -Wwrite-strings   -O3 -DNDEBUG -fPIC -fvisibility=hidden -fno-stack-protector -Os -ffunction-sections -fdata-sections -MD -MT CMakeFiles/nanoeigenpy.dir/src/module.cpp.o -MF CMakeFiles/nanoeigenpy.dir/src/module.cpp.o.d -o CMakeFiles/nanoeigenpy.dir/src/module.cpp.o -c /build/source/src/module.cpp
In file included from /nix/store/sf143i07c0f9lfgh0vhljcldwk406aag-eigen-3.4.1/include/eigen3/Eigen/CholmodSupport:16,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-base.hpp:7,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-decomposition.hpp:6,
                 from /build/source/include/nanoeigenpy/decompositions/sparse/cholmod/cholmod-simplicial-llt.hpp:6,
                 from /build/source/include/nanoeigenpy/decompositions.hpp:33,
                 from /build/source/src/module.cpp:5:
/nix/store/wyqd36wdjcphdm6s59k96pkvzrgqmlp5-suitesparse-7.12.1-dev/include/suitesparse/cholmod.h:474:10: fatal error: cublas_v2.h: No such file or directory
  474 | #include &lt;cublas_v2.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/nanoeigenpy.dir/build.make:82: CMakeFiles/nanoeigenpy.dir/src/module.cpp.o] Error 1
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:2395: CMakeFiles/nanoeigenpy.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/source/build&#x27;
[ 89%] Built target nanobind-testing
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:149: all] Error 2</pre>

python314Packages.opensfm
<pre>    return hook(config_settings)
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/anlam155x0g13kq77cxrjdwq1jcbr5nv-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 54, in build_c_extension
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-j32&#x27;]&#x27; returned non-zero exit status 2.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.petsc4py
<pre>  optimization flags for your system with CXXOPTFLAGS=&quot;optimization flags&quot; see
  config/examples/arch-*-opt.py for examples
================================================================================
================================================================================
                                     ***** WARNING *****
  Using default FC optimization flags &quot;-g -O&quot;. You might consider manually setting optimal
  optimization flags for your system with FOPTFLAGS=&quot;optimization flags&quot; see
  config/examples/arch-*-opt.py for examples
================================================================================
TESTING: checkInclude from config.headers(config/BuildSystem/config/headers.py:8
*********************************************************************************************
           UNABLE to CONFIGURE with GIVEN OPTIONS (see configure.log for details):
---------------------------------------------------------------------------------------------
  Unable to find suitesparse in default locations!
  Perhaps you can specify with --with-suitesparse-dir=&lt;directory&gt;
  If you do not want SuiteSparse, then give --with-suitesparse=0
  You might also consider using --download-suitesparse instead
*********************************************************************************************

</pre>

xfitter
<pre>  &quot;yaml_DIR&quot; to a directory containing one of the above files.  If &quot;yaml&quot;
  provides a separate development package or SDK, be sure it has been
  installed.

-- Found ZLIB: /nix/store/ri9paa3mri4kqakljak8ldvbcp7lpmif-zlib-1.3.1/lib/libz.so (found version &quot;1.3.1&quot;)
-- Skipping optional CERES minimizer because Ceres library was not found
(If Ceres is actually installed, set Ceres_DIR environment variable to its install prefix)
-- Skipping optional evolution APFELxx because APFELxx library was not found
-- Skipping optional reaction BaseHVQMNR because ROOT library was not found
-- Skipping optional reaction cbdiff because ROOT library was not found
-- Skipping optional reaction ReactionHVQMNR_LHCb_7TeV_beauty because ROOT library was not found
-- Skipping optional reaction ReactionHVQMNR_LHCb_7TeV_charm because ROOT library was not found
-- Skipping optional reaction Hathor because Hathor library was not found
-- Skipping optional reaction HathorMSR because Hathor library was not found
-- Skipping optional reaction HathorSingleTop because Hathor library was not found
-- Skipping optional tool xfitter-draw because ROOT library was not found
-- Skipping optional profiling tools since yaml (C-version) is not found
-- Skipping optional profiling tools since yaml (C-version) is not found
-- Configuring incomplete, errors occurred!</pre>
