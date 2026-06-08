From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.hdf5plugin: build using system libraries; bzip2_1_1: drop
Date: Mon, 08 Jun 2026 20:48:21 +0000
Message-ID: <526391.c4653401684@nixpkgs.nixlore.dev>
In-Reply-To: <526391@nixpkgs.nixlore.dev>
References: <526391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526391#issuecomment-4653401684
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526391`
Commit: `65a8685443af217d206ed9afabbc6c46c22f73fc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.emmiai-noether
- python314Packages.emmiai-noether

  :white_check_mark: 96 packages built:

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
- freecad
- gdcm
- howdy
- itk (itk_5)
- itk_5_2
- linux-enable-ir-emitter
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- optiland
- otb
- paraview
- parmmg
- pcl
- python313Packages.adios2
- python313Packages.dicom2nifti
- python313Packages.f3d
- python313Packages.fabio
- python313Packages.fast-simplification
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.hdf5plugin
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.nexusformat
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.pymedio
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.adios2
- python314Packages.dicom2nifti
- python314Packages.f3d
- python314Packages.fabio
- python314Packages.fast-simplification
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.hdf5plugin
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.nexusformat
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.pymedio
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- rtabmap
- silx
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- zfp

---

python313Packages.emmiai-noether
<pre>adding &#x27;noether/training/trainers/types.py&#x27;
adding &#x27;noether/training/trainers/weighted_loss.py&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/METADATA&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;emmiai_noether-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built emmiai_noether-2.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/emmiai_noether-2.0.0...OK
Repacking wheel as ./emmiai_noether-2.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for emmiai_noether-2.0.0-py3-none-any.whl
  - torch==2.11.0 not satisfied by version 2.12.0</pre>
