From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 14:47:15 +0000
Message-ID: <431612.r3097500968@nixpkgs.nixlore.dev>
In-Reply-To: <431612@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#pullrequestreview-3097500968
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff lgtm. review seems almost OK too:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `134132b58d0ffe1c4d5ff5191852a6712174d17f`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.pydicom-seg
- python313Packages.pydicom-seg.dist

  :x: 14 packages failed to build:

- pflotran
- precice
- python312Packages.fenics
- python312Packages.fenics.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.fenics
- python313Packages.fenics.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

  :white_check_mark: 290 packages built:

- aligator
- aligator.doc
- ants
- appcsxcad
- bonmin
- c3d
- casadi
- cloudcompare
- crocoddyl
- crocoddyl.doc
- csxcad
- dartsim
- dolfinx
- elastix
- elmerfem
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- getdp
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- ipopt
- itk
- itk_5_2
- libsForQt5.qcsxcad
- libsForQt5.qcsxcad.dev
- mim-solvers
- mirtk
- mrtrix
- mumps
- mumps-mpi
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openems
- openturns
- otb
- pagmo2
- pcl
- petsc
- pinocchio
- pinocchio.doc
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.cyipopt
- python312Packages.cyipopt.dist
- python312Packages.dartsim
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
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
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
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.mim-solvers
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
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
- python312Packages.openturns
- python312Packages.petsc4py
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pygmo
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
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
- python312Packages.slepc4py
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.vtk
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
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
- python313Packages.dipy
- python313Packages.dipy.dist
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
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.mim-solvers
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
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.openturns
- python313Packages.petsc4py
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
- python313Packages.slepc4py
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- vtk-full (python313Packages.vtk)
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- rtabmap
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- scotch
- scotch.bin
- scotch.dev
- simpleitk
- slepc
- therion
- tsid
- tsid.doc
- vtk
- vtkWithQt5
- vtkWithQt6

pymatgen is fine on hydra but has 1 repetable test failure on my side:
```python
python3.12-pymatgen> =================================== FAILURES ===================================
python3.12-pymatgen> _____________________ TestHeisenbergMapper.test_get_igraph _____________________
python3.12-pymatgen> [gw6] linux -- Python 3.12.11 /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12
python3.12-pymatgen> self = <analysis.magnetism.test_heisenberg.TestHeisenbergMapper object at 0x7ffd80e250d0>
python3.12-pymatgen>     def test_get_igraph(self):
python3.12-pymatgen>         for hm in self.hms:
python3.12-pymatgen> >           igraph = hm.get_interaction_graph()
python3.12-pymatgen> /build/source/tests/analysis/magnetism/test_heisenberg.py:69:
python3.12-pymatgen> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pymatgen> self = <pymatgen.analysis.magnetism.heisenberg.HeisenbergMapper object at 0x7ffd76432ae0>
python3.12-pymatgen> filename = None
python3.12-pymatgen>     def get_interaction_graph(self, filename=None):
python3.12-pymatgen>         """Get a StructureGraph with edges and weights that correspond to exchange
python3.12-pymatgen>         interactions and J_ij values, respectively.
python3.12-pymatgen>     
python3.12-pymatgen>         Args:
python3.12-pymatgen>             filename (str): if not None, save interaction graph to filename.
python3.12-pymatgen>     
python3.12-pymatgen>         Returns:
python3.12-pymatgen>             StructureGraph: Exchange interaction graph.
python3.12-pymatgen>         """
python3.12-pymatgen>         structure = self.ordered_structures[0]
python3.12-pymatgen>         sgraph = self.sgraphs[0]
python3.12-pymatgen>     
python3.12-pymatgen>         igraph = StructureGraph.from_empty_graph(
python3.12-pymatgen>             structure, edge_weight_name="exchange_constant", edge_weight_units="meV"
python3.12-pymatgen>         )
python3.12-pymatgen>     
python3.12-pymatgen> >       if "<J>" in self.ex_params:  # Only <J> is available
python3.12-pymatgen> E       TypeError: argument of type 'NoneType' is not iterable
python3.12-pymatgen> /nix/store/m8yi1rb3v7xikna4y6r93p3c8xl3zvnl-python3.12-pymatgen-2025.6.14/lib/python3.12/site-packages/pymatgen/analysis/magnetism/heisenberg.py:550: TypeError
```
Not sure if related though
