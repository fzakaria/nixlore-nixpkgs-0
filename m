From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 12.9 -> 12.10
Date: Thu, 20 Nov 2025 20:41:34 +0000
Message-ID: <459906.c3559970657@nixpkgs.nixlore.dev>
In-Reply-To: <459906@nixpkgs.nixlore.dev>
References: <459906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459906#issuecomment-3559970657
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459906`
Commit: `72c304a9f32d02e5b1f4fcefaecb057aa79fbf29`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  :white_check_mark: 138 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- gdcm
- haskellPackages.primecount
- haskellPackages.primecount.doc
- haskellPackages.primesieve
- haskellPackages.primesieve.doc
- itk (itk_5)
- itk_5_2
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- openturns
- otb
- paraview
- parmmg
- parmmg.dev
- pcl
- primecount
- primecount.dev
- primecount.lib
- primecount.man
- primesieve
- primesieve.dev
- primesieve.lib
- primesieve.man
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.gdcm
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.itk
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python312Packages.openturns
- python312Packages.primecountpy
- python312Packages.primecountpy.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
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
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.vtk
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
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
- python313Packages.openturns
- python313Packages.primecountpy
- python313Packages.primecountpy.dist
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
- qcsxcad
- qcsxcad.dev
- rtabmap
- sage
- sageWithDoc
- simpleitk
- therion
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6

---

Error logs: `x86_64-linux`

python312Packages.pymatgen
```
_____________________ TestHeisenbergMapper.test_get_igraph _____________________
[gw7] linux -- Python 3.12.12 /nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12

self = <analysis.magnetism.test_heisenberg.TestHeisenbergMapper object at 0x7ffd831e36b0>

    def test_get_igraph(self):
        for hm in self.hms:
>           igraph = hm.get_interaction_graph()
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^

/build/source/tests/analysis/magnetism/test_heisenberg.py:69: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <pymatgen.analysis.magnetism.heisenberg.HeisenbergMapper object at 0x7ffd78f03fb0>
filename = None

    def get_interaction_graph(self, filename=None):
        """Get a StructureGraph with edges and weights that correspond to exchange
        interactions and J_ij values, respectively.
    
        Args:
            filename (str): if not None, save interaction graph to filename.
    
        Returns:
            StructureGraph: Exchange interaction graph.
        """
        structure = self.ordered_structures[0]
        sgraph = self.sgraphs[0]
    
        igraph = StructureGraph.from_empty_graph(
            structure, edge_weight_name="exchange_constant", edge_weight_units="meV"
        )
    
>       if "<J>" in self.ex_params:  # Only <J> is available
           ^^^^^^^^^^^^^^^^^^^^^^^
E       TypeError: argument of type 'NoneType' is not iterable

1 failed, 3005 passed, 214 skipped, 450866 warnings in 157.02s (0:02:37)
```
