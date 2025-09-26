From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-cpp: fix build with gcc15
Date: Fri, 26 Sep 2025 08:31:47 +0000
Message-ID: <446120.c3337364301@nixpkgs.nixlore.dev>
In-Reply-To: <446120@nixpkgs.nixlore.dev>
References: <446120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446120#issuecomment-3337364301
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446120`
Commit: `2c06bb1950d996762d8e1c17f58d24bdf1df7707`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- huggle
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 7 packages failed to build:

- portmod
- portmod.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- xfitter

  :white_check_mark: 344 packages built:

- adios2
- ants
- appcsxcad
- art
- ashuffle
- ayatana-indicator-power
- blender
- blender-hip
- blendfarm
- brise
- c3d
- calamares
- calamares-nixos
- calamares.debug
- clang-uml
- cloudcompare
- contour
- contour.terminfo
- coreboot-configurator
- csxcad
- d-seams
- dcgm
- dolfinx
- ebpf-verifier
- elastix
- elmerfem
- embree
- embree2
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- fcitx5-rime
- freecad
- gdcm
- gpupad
- grandorgue
- ibus-engines.rime
- ieda
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- interception-tools
- interception-tools-plugins.dual-function-keys
- ip2unix
- itk (itk_5)
- itk_5_2
- jami
- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- krita
- krita-plugin-gmic
- ld-audit-search-mod
- libmamba
- libpointmatcher
- librime
- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_12.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_16.sysdig)
- linuxKernel.packages.linux_6_6.sysdig
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig, linuxPackages_xanmod_stable.sysdig)
- linyaps
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- lomiri.hfd-service
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.qtmir
- lomiri.qtmir.dev
- luaformatter
- mamba-cpp
- materialx (python313Packages.materialx)
- meshlab
- meshlab-unstable
- micromamba
- mir
- mir.dev
- mir_2_15
- mir_2_15.dev
- miracle-wm
- miriway
- mirtk
- mongodb (mongodb-7_0)
- mrtrix
- nnpdf (python313Packages.nnpdf)
- octavePackages.dicom
- olive-editor
- opencolorio
- openems
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openloco
- openmw
- openusd
- openxcom
- osl
- otb
- paraview
- pcl
- pdns
- prometheus-dcgm-exporter
- python312Packages.adios2
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.embreex
- python312Packages.embreex.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.itk
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python312Packages.materialx
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.nnpdf
- python312Packages.openusd
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.adios2
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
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
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.embreex
- python313Packages.embreex.dist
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
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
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
- python313Packages.openusd
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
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
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- qdmr
- qtcreator
- qtcreator.dev
- rime-data
- rime-ls
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rtabmap
- saunafs
- saunafs.dev
- saunafs.man
- scopehal-apps
- simpleitk
- supermariowar
- sysdig
- therion
- thinkfan
- timeloop
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- way-displays
- yaml-cpp

---

Error logs: `x86_64-linux`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/io/vasp/test_outputs.py:1666: h5py required for HDF5 support.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/core/test_structure.py:1991: TODO: #3958 wait for matgl resolve of torch dependency
SKIPPED [1] tests/core/test_structure.py:2004: could not import &#x27;matgl&#x27;: No module named &#x27;matgl&#x27;
SKIPPED [1] tests/core/test_structure.py:2018: could not import &#x27;matgl&#x27;: No module named &#x27;matgl&#x27;
SKIPPED [1] tests/core/test_structure.py:2026: could not import &#x27;matgl&#x27;: No module named &#x27;matgl&#x27;
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import &#x27;openbabel&#x27;: No module named &#x27;openbabel&#x27;
SKIPPED [1] tests/core/test_structure.py:2663: could not import &#x27;tblite&#x27;: No module named &#x27;tblite&#x27;
SKIPPED [1] tests/core/test_structure.py:2671: Pytorch and TBLite clash. https://github.com/materialsproject/pymatgen/pull/3060
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
1 failed, 3005 passed, 214 skipped, 445075 warnings in 121.79s (0:02:01)</pre>

---

7 build failures seem to be unrelated, also fail on current `master`.
