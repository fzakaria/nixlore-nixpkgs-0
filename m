From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: 2.5.0 -> 2.5.1
Date: Mon, 27 Apr 2026 00:00:40 +0000
Message-ID: <512786.c4323354536@nixpkgs.nixlore.dev>
In-Reply-To: <512786@nixpkgs.nixlore.dev>
References: <512786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512786#issuecomment-4323354536
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512786 --checkout commit`
Commit: `43dc57e8913e166084fcbe3946bf67b34f9d022e`

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- optiland
- python313Packages.optiland
- python314Packages.optiland

  :x: 7 packages failed to build:

- gnudatalanguage
- octavePackages.dicom
- openems
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 114 packages built:

- adios2
- ants
- appcsxcad
- cloudcompare
- csxcad
- cudaPackages.libcublasmp
- cudaPackages.libcublasmp.dev
- cudaPackages.libcublasmp.include
- cudaPackages.libcublasmp.lib
- cudaPackages.libnvshmem
- dolfinx
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- itk (itk_5)
- itk_5_2
- libfabric
- libfabric.dev
- libfabric.man
- mirtk
- mpich
- mpich-pmix
- mpich-pmix.bin
- mpich-pmix.dev
- mpich-pmix.doc
- mpich-pmix.man
- mpich.bin
- mpich.dev
- mpich.doc
- mpich.man
- opensplatWithCuda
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
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchaudio-bin
- python313Packages.torchaudio-bin.dist
- python313Packages.torchvision-bin
- python313Packages.torchvision-bin.dist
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
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.torchWithCuda
- python314Packages.torchWithCuda.cxxdev
- python314Packages.torchWithCuda.dev
- python314Packages.torchWithCuda.dist
- python314Packages.torchWithCuda.lib
- python314Packages.torchaudio-bin
- python314Packages.torchaudio-bin.dist
- python314Packages.torchvision-bin
- python314Packages.torchvision-bin.dist
- python314Packages.vtk
- qcsxcad
- qcsxcad.dev
- rtabmap
- therion
- tmpi
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6

---

Error logs: `aarch64-linux`

gnudatalanguage
<pre>	192 - test_tag_names.pro (Subprocess aborted)
	193 - test_tiff.pro (Subprocess aborted)
	194 - test_total.pro (Subprocess aborted)
	195 - test_triangulate.pro (Subprocess aborted)
	196 - test_trired.pro (Subprocess aborted)
	197 - test_trisol.pro (Subprocess aborted)
	198 - test_tv.pro (Subprocess aborted)
	199 - test_typename.pro (Subprocess aborted)
	200 - test_voigt.pro (Subprocess aborted)
	201 - test_wavelet.pro (Subprocess aborted)
	202 - test_where.pro (Subprocess aborted)
	203 - test_window_background.pro (Subprocess aborted)
	204 - test_wordexp.pro (Subprocess aborted)
	205 - test_wordexp_null_string.pro (Subprocess aborted)
	206 - test_xdr.pro (Subprocess aborted)
	207 - test_xmlsax.pro (Subprocess aborted)
	208 - test_zeropoly.pro (Subprocess aborted)
	209 - test_write_csv.pro (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
