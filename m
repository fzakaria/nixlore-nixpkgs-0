From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 63.0 -> 64.0
Date: Tue, 11 Aug 2026 06:52:51 +0000
Message-ID: <550438.c5249978132@nixpkgs.nixlore.dev>
In-Reply-To: <550438@nixpkgs.nixlore.dev>
References: <550438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550438#issuecomment-5249978132
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550438`
Commit: `0f6493826ff62256287d549a44a69748a6f9a309`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 20 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- cloudcompare
- migrate
- otb
- python313Packages.baselines
- python313Packages.pymedio
- python313Packages.pyotb
- python313Packages.pyprecice
- python313Packages.pyradiomics
- python313Packages.pyslurm
- python314Packages.pymedio
- python314Packages.pyotb
- python314Packages.pyprecice
- python314Packages.pyradiomics
- python314Packages.pyslurm
- qemu_full
- sambaFull (samba4Full)
- vpp
- vtk_9_6

  :white_check_mark: 267 packages built:

- adios2
- ants
- appcsxcad
- arpack-mpi
- aws-ofi-nccl
- bambuddy
- c3d
- catalyst
- chickenPackages_5.chickenEggs.mpi
- costa
- cp2k
- csxcad
- cudaPackages.libcublasmp
- cudaPackages.libcudss
- cudaPackages.libcufile
- cudaPackages.libcusolvermp
- cudaPackages.libnvshmem
- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nsight_compute
- cudaPackages.nsight_systems
- dbcsr
- dcgm
- dl-poly-classic-mpi
- dolfinx
- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_1.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- dtcmp
- elastix
- elmerfem
- elpa
- exhibit
- ezminc
- f3d
- fftwMpi
- freecad
- gdcm
- getdp
- globalarrays
- gromacsCudaMpi
- gromacsDoubleMpi
- gromacsMpi
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hdf5-fortran-mpi
- hdf5-mpi
- highfive-mpi
- howdy
- hp2p
- hpcg
- hpl
- hypre
- intel-oneapi-toolkit
- ior
- itk (itk_5)
- itk_5_2
- kagen
- kahip
- kaminpar
- lammps-mpi
- libcircle
- libmbd
- libsupermesh
- libvdwxc
- linux-enable-ir-emitter
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- lwgrp
- mirtk
- mpi (openmpi)
- mpifileutils
- mrtrix
- mstflint
- mumps-mpi
- mvapich
- nest-mpi
- netcdf-mpi
- netgen (python314Packages.netgen-mesher)
- neuron-mpi
- nfs-ganesha
- nix-scheduler-hook
- ntirpc
- nwchem
- octavePackages.dicom
- octopus
- openems
- opensm
- opensplatWithCuda
- opensplatWithRocm
- openvswitch-dpdk
- optiland
- osu-micro-benchmarks
- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
- paraview
- parmetis
- parmmg
- pcl
- pdi
- petsc
- pfft
- pflotran
- pnetcdf
- pnfft
- precice
- prometheus-dcgm-exporter
- python313Packages.adios2
- python313Packages.catalyst
- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.cuda-bindings
- python313Packages.cupy
- python313Packages.dask-mpi
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.flash-attn-4
- python313Packages.gdcm
- python313Packages.gpaw
- python313Packages.gstools
- python313Packages.h5py-mpi
- python313Packages.hoomd-blue
- python313Packages.itk
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.kahip
- python313Packages.libsupermesh
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.meep
- python313Packages.mpi-pytest
- python313Packages.mpi4py
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.nest
- python313Packages.netgen-mesher
- python313Packages.ngff-zarr
- python313Packages.nifty8
- python313Packages.nvidia-cutlass
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pykrige
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.quack-kernels
- python313Packages.simpleitk
- python313Packages.sirius
- python313Packages.slepc4py
- python313Packages.torchWithCuda
- python313Packages.torchWithRocm
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.adios2
- python314Packages.catalyst
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.cuda-bindings
- python314Packages.cupy
- python314Packages.dask-mpi
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.flash-attn-4
- python314Packages.gdcm
- python314Packages.gpaw
- python314Packages.gstools
- python314Packages.h5py-mpi
- python314Packages.hoomd-blue
- python314Packages.itk
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.kahip
- python314Packages.libsupermesh
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.meep
- python314Packages.mpi-pytest
- python314Packages.mpi4py
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.nest
- python314Packages.ngff-zarr
- python314Packages.nifty8
- python314Packages.nvidia-cutlass
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pykrige
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.quack-kernels
- python314Packages.simpleitk
- python314Packages.sirius
- python314Packages.slepc4py
- python314Packages.torchWithCuda
- python314Packages.torchWithRocm
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- qperf
- quantum-espresso
- raxml-mpi
- rdma-core
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocshmem
- rtabmap
- scalapack
- scalapack-ilp64
- scipopt-ug
- siesta
- siesta-mpi
- simpleitk
- sirius
- slepc
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- spdk
- spfft
- spla
- superlu_dist
- tests.pkg-config.defaultPkgConfigPackages.ompi
- tests.pkg-config.defaultPkgConfigPackages.ompi-c
- tests.pkg-config.defaultPkgConfigPackages.ompi-cxx
- tests.pkg-config.defaultPkgConfigPackages.ompi-f77
- tests.pkg-config.defaultPkgConfigPackages.ompi-f90
- tests.pkg-config.defaultPkgConfigPackages.ompi-fort
- tests.testers.hasCmakeConfigModules.boost-has-boost_mpi
- tests.testers.hasCmakeConfigModules.boost_mpi-does-not-have-mpi
- therion
- tmpi
- trilinos-mpi
- tt-metal
- ucc
- ucx
- viskores
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- xyce-parallel

---

Error logs: `x86_64-linux`

cloudcompare
<pre>/nix/store/15f8ds1lbxyrimwmhaa2lk920zkri8ig-qtbase-5.15.19-dev/include/QtCore/qtextstream.h:293:75: note: declared here
  293 | Q_CORE_EXPORT QT_DEPRECATED_VERSION_X(5, 15, &quot;Use Qt::endl&quot;) QTextStream &amp;endl(QTextStream &amp;s);
      |                                                                           ^~~~
/build/source/qCC/ccCommandLineCommands.cpp:6742:76: warning: &#x27;this&#x27; pointer is null [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-nonnull-Wnonnull8;;]
 6742 |                                 dataAsCloud-&gt;setCurrentDisplayedScalarField(dataWeightsSFIndex);
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
In file included from /build/source/libs/CCPluginAPI/include/ccCommandLineInterface.h:23,
                 from /build/source/qCC/ccCommandLineCommands.h:6,
                 from /build/source/qCC/ccCommandLineCommands.cpp:37:
/build/source/libs/qCC_db/include/ccPointCloud.h:251:14: note: in a call to non-static member function &#x27;void ccPointCloud::setCurrentDisplayedScalarField(int)&#x27;
  251 |         void setCurrentDisplayedScalarField(int index);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/qCC/ccCommandLineCommands.cpp:6756:77: warning: &#x27;this&#x27; pointer is null [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-nonnull-Wnonnull8;;]
 6756 |                                 modelAsCloud-&gt;setCurrentDisplayedScalarField(modelWeightsSFIndex);
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
/build/source/libs/qCC_db/include/ccPointCloud.h:251:14: note: in a call to non-static member function &#x27;void ccPointCloud::setCurrentDisplayedScalarField(int)&#x27;
  251 |         void setCurrentDisplayedScalarField(int index);
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:7762: qCC/CMakeFiles/CloudCompare.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

migrate
<pre>ranlib libharu.a
make[1]: Leaving directory &#x27;/build/migrate-5.0.6/src/haru&#x27;
Using system zlib architecture
Compile the main source files and create the threaded executable
make[1]: Entering directory &#x27;/build/migrate-5.0.6/src&#x27;
src/data.c: In function &#x27;read_distance_fromfile&#x27;:
src/data.c:2595:17: warning: ignoring return value of &#x27;fscanf&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
 2595 |                 fscanf (dfile, &quot;%lf&quot;, &amp;m[i][j]);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/heating.c: In function &#x27;tpool_thread&#x27;:
src/heating.c:216:10: error: too many arguments to function &#x27;myworkp-&gt;routine&#x27;; expected 0, have 1
  216 |         (*(myworkp-&gt;routine)) (myworkp-&gt;arg);
      |         ~^~~~~~~~~~~~~~~~~~~~  ~~~~~~~~~~~~
In file included from src/heating.c:54:
src/heating.h:40:12: note: declared here
   40 |     void (*routine) ();
      |            ^~~~~~~
make[1]: *** [Makefile:188: heating.o] Error 1
make[1]: Leaving directory &#x27;/build/migrate-5.0.6/src&#x27;
make: *** [Makefile:238: thread] Error 2</pre>

otb
<pre>-- Performing Test COMPILE_GDAL_HAS_OGR - Success
-- Performing Test GDAL_FORMATS_LIST
-- Performing Test GDAL_FORMATS_LIST - Success
-- Performing Test GDAL_HAS_JPEG
-- Performing Test GDAL_HAS_JPEG - Success
-- Performing Test GDAL_HAS_GTiff
-- Performing Test GDAL_HAS_GTiff - Success
-- Performing Test GDAL_CAN_CREATE_GTiff
Setting GDAL_CONFIG_CHECKING to ON. (all GDAL tests will run again)
CMake Error at Modules/ThirdParty/GDAL/otb-module-init.cmake:51 (message):
  Compiling Test GDAL_CAN_CREATE_GTiff - Failed

Call Stack (most recent call first):
  Modules/ThirdParty/GDAL/otb-module-init.cmake:66 (error_message)
  Modules/ThirdParty/GDAL/otb-module-init.cmake:125 (gdal_try_run)
  CMake/OTBModuleEnablement.cmake:290 (include)
  CMakeLists.txt:288 (include)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.baselines
<pre>                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sz6128rgqgf4pmrsjkajjmm4byykb5gc-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 50, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.43s ===============================</pre>

python313Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/l865g3yi6skpxcyb62hhwgb1dkwiq21z-python3.13-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1786424175.616114] [localhost:270  :0]       tcp_iface.c:982  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pyradiomics
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: radiomics
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyradiomics&#x27; derivation has version &#x27;3.1.0&#x27; but .dist-info/METADATA specifies version &#x27;3.0.1a1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pymedio
<pre>    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
____________________ ERROR collecting tests/test_pymedio.py ____________________
tests/test_pymedio.py:18: in &lt;module&gt;
    import pymedio.dicom as miod
pymedio/dicom.py:35: in &lt;module&gt;
    import pymedio.base as miob
pymedio/base.py:25: in &lt;module&gt;
    class BasicImage(npt.NDArray[miot.DType]):
E   TypeError: typealias() takes exactly 2 positional arguments (3 given)
=========================== short test summary info ============================
ERROR pymedio/base.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/dicom.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR pymedio/image.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
ERROR tests/test_pymedio.py - TypeError: typealias() takes exactly 2 positional arguments (3 given)
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.40s ===============================</pre>

python314Packages.pyprecice
<pre>patching script interpreter paths in /nix/store/fxf3y8pl0k45q3svvhncd5hfxp95rnhp-python3.14-pyprecice-3.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: precice
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[1786424186.173351] [localhost:272  :0]       tcp_iface.c:982  UCX  ERROR scandir(/sys/class/net) failed: No such file or directory
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pyprecice&#x27; derivation has version &#x27;3.4.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.pyslurm
<pre>        cmd,
        ^^^^
    ...&lt;3 lines&gt;...
        self._arbitrary_args(config_settings),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 410, in _build_with_temp_dir
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 227, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 207, in setup_package
  File &quot;&lt;string&gt;&quot;, line 109, in check_version
RuntimeError: Slurm version mismatch: requires Slurm 25.11, found 26.5

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

vpp
<pre>[ 90%] Built target vrrp_plugin
[ 90%] Built target vhost_plugin_icl
[ 90%] Linking C shared library ../../../lib/vpp_plugins/ioam_plugin.so
[ 90%] Built target ioam_plugin
[ 90%] Built target vhost_plugin_hsw
[ 90%] Linking C shared library ../../../lib/vpp_plugins/vxlan_plugin.so
[ 90%] Built target vxlan_plugin
[ 90%] Linking C shared library ../../../lib/vpp_plugins/npol_plugin.so
[ 90%] Built target npol_plugin
[ 90%] Built target rdma_plugin_hsw
[ 90%] Linking C shared library ../../../lib/vpp_plugins/pvti_plugin.so
[ 90%] Built target pvti_plugin
[ 90%] Built target vnet_objs
[ 90%] Linking C executable ../../nix/store/nis34pmcb4a2iih5rxy397g8yzg04iwl-vpp-26.02/bin/test_infra
[ 90%] Built target test_infra
[ 90%] Linking C shared library ../../../lib/vpp_plugins/memif_plugin.so
[ 90%] Built target memif_plugin
[ 90%] Linking C shared library ../../../lib/vpp_plugins/acl_plugin.so
[ 90%] Built target acl_plugin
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
  /nix/store/jq83by51kwzwgmxnqhypf9b3hl3isagf-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
