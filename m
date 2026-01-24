From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: fix cuda stdenv
Date: Sat, 24 Jan 2026 09:57:42 +0000
Message-ID: <482987.c3794363109@nixpkgs.nixlore.dev>
In-Reply-To: <482987@nixpkgs.nixlore.dev>
References: <482987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482987#issuecomment-3794363109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482987 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `8db766584001094d74bb1ea603a286ae984d0fbf`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.pydicom-seg
- python313Packages.pydicom-seg.dist
- python314Packages.pydicom-seg
- python314Packages.pydicom-seg.dist

  :white_check_mark: 125 packages built:

- adios2
- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- dolfinx
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- howdy
- itk
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- nixpkgs-manual
- octavePackages.dicom
- openems
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- python313Packages.adios2
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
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
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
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
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
- python314Packages.adios2
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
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
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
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
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- simpleitk
- therion
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- zfp

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- c3d
- mrtrix

  :white_check_mark: 83 packages built:

- adios2
- ants
- appcsxcad
- cloudcompare
- csxcad
- dolfinx
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- itk
- itk_5_2
- mirtk
- nixpkgs-manual
- octavePackages.dicom
- openems
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- python313Packages.adios2
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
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
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.vtk
- python314Packages.adios2
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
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
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- therion
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- zfp
