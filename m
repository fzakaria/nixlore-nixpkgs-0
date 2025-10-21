From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipopt: cleanup
Date: Tue, 21 Oct 2025 21:48:59 +0000
Message-ID: <453929.c3429688782@nixpkgs.nixlore.dev>
In-Reply-To: <453929@nixpkgs.nixlore.dev>
References: <453929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453929#issuecomment-3429688782
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453929`
Commit: `aa5768a27e7f7d7ad224935630e5f201aae91cdd`

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- elmerfem
- f3d
- paraview
- pcl
- python312Packages.f3d
- python313Packages.f3d
- vtk-full
- vtkWithQt6

  :x: 14 packages failed to build:

- dartsim
- itk_5_2
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.dartsim
- python312Packages.ortools (python312Packages.ortools.python)
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.dartsim
- scipopt-scip
- scipopt-ug

  :white_check_mark: 96 packages built:

- aligator
- aligator.doc
- ants
- bonmin
- casadi
- crocoddyl
- crocoddyl.doc
- gdcm
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- ipopt
- ipopt.bin
- ipopt.dev
- ipopt.doc
- itk (itk_5)
- mim-solvers
- ndcurves
- ndcurves.doc
- octavePackages.dicom
- openturns
- pinocchio
- pinocchio.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.cyipopt
- python312Packages.cyipopt.dist
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.gdcm
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.openturns
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.pygmo
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.tsid
- python312Packages.tsid.doc
- python312Packages.vtk
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.cyipopt
- python313Packages.cyipopt.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.openturns
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pygmo
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.tsid
- python313Packages.tsid.doc
- python313Packages.vtk
- tsid
- tsid.doc
- vtk (vtk_9_5)
- vtk-dicom

---

Error logs: `aarch64-darwin`

itk_5_2
<pre>-- Enabled ITKVideoCore, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVideoFiltering, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVideoIO, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVoronoi, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKVtkGlue, requested by Module_ITKVtkGlue.
-- Enabled ITKWatersheds, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled ITKZLIB, requested by ITK_BUILD_DEFAULT_MODULES.
-- Enabled SimpleITKFilters, requested by Module_SimpleITKFilters.
-- Double correction test returned: 89255.0/1e22 = 8.9255e-18
CMake Error at Modules/ThirdParty/KWSys/src/KWSys/CMakeLists.txt:89 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
