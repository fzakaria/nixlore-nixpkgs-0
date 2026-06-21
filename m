From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Sun, 21 Jun 2026 10:47:15 +0000
Message-ID: <519873.c4761703390@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#issuecomment-4761703390
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519873`
Commit: `bd1aabb3dfab2657aafdc2eec5d428ed1913e8b6`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- libsupermesh

  :white_check_mark: 32 packages built:

- dolfinx
- getdp
- petsc
- pflotran
- precice
- python313Packages.fenics-basix
- python313Packages.fenics-dolfinx
- python313Packages.fenics-ffcx
- python313Packages.fenics-ufl
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-ufl
- python313Packages.libsupermesh
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.pyadjoint-ad
- python313Packages.pyprecice
- python313Packages.slepc4py
- python314Packages.fenics-basix
- python314Packages.fenics-dolfinx
- python314Packages.fenics-ffcx
- python314Packages.fenics-ufl
- python314Packages.firedrake
- python314Packages.firedrake-fiat
- python314Packages.firedrake-ufl
- python314Packages.libsupermesh
- python314Packages.petsc4py
- python314Packages.petsctools
- python314Packages.pyadjoint-ad
- python314Packages.pyprecice
- python314Packages.slepc4py
- slepc

---

libsupermesh
<pre>[78/116] Building Fortran object CMakeFiles/test_intersection_finder_3d.dir/src/tests/test_intersection_finder_3d.F90.o
[79/116] Building CXX object CMakeFiles/test_intersection_finder_3d.dir/src/tests/test_main.cpp.o
[80/116] Building CXX object CMakeFiles/test_intersection_finder_completeness_1d.dir/src/tests/test_main.cpp.o
[81/116] Building Fortran object CMakeFiles/test_intersection_finder_completeness_1d.dir/src/tests/test_intersection_finder_completeness_1d.F90.o
[82/116] Building CXX object CMakeFiles/test_intersection_finder_completeness_2d.dir/src/tests/test_main.cpp.o
[83/116] Building Fortran object CMakeFiles/test_intersection_finder_completeness_2d.dir/src/tests/test_intersection_finder_completeness_2d.F90.o
[84/116] Building CXX object CMakeFiles/test_intersection_finder_completeness_3d.dir/src/tests/test_main.cpp.o
[85/116] Building Fortran object CMakeFiles/supermesh.dir/src/Parallel_Supermesh.F90.o
[86/116] Building Fortran object CMakeFiles/test_intersection_finder_completeness_3d.dir/src/tests/test_intersection_finder_completeness_3d.F90.o
[87/116] Building Fortran object CMakeFiles/supermesh.dir/src/libsupermesh.F90.o
[88/116] Building CXX object CMakeFiles/test_interval_intersector.dir/src/tests/test_main.cpp.o
[89/116] Linking CXX shared library libsupermesh.so
FAILED: [code=1] libsupermesh.so
: &amp;&amp; /nix/store/6j43ni5gafqs78h2rdg8i0p52jsmfnh5-openmpi-5.0.10-dev/bin/mpicxx -fPIC -std=c++11 -fPIC -O3 -DNDEBUG  -shared -Wl,-rpath -Wl,/nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib -Wl,--enable-new-dtags  -Wl,--dependency-file=CMakeFiles/supermesh.dir/link.d -Wl,-soname,libsupermesh.so -o libsupermesh.so CMakeFiles/supermesh.dir/src/C_bindings.F90.o CMakeFiles/supermesh.dir/src/Data_Structures_C++.cpp.o CMakeFiles/supermesh.dir/src/Data_Structures_C.c.o CMakeFiles/supermesh.dir/src/Debug.F90.o CMakeFiles/supermesh.dir/src/Debug_C.c.o CMakeFiles/supermesh.dir/src/Graphs.F90.o CMakeFiles/supermesh.dir/src/Halo_Ownership.F90.o CMakeFiles/supermesh.dir/src/Integer_Map.F90.o CMakeFiles/supermesh.dir/src/Integer_Set.F90.o CMakeFiles/supermesh.dir/src/Intersection_Finder.F90.o CMakeFiles/supermesh.dir/src/Intersections.F90.o CMakeFiles/supermesh.dir/src/Interval_Intersection.F90.o CMakeFiles/supermesh.dir/src/Octree_Intersection_Finder.F90.o CMakeFiles/supermesh.dir/src/Parallel_Supermesh.F90.o CMakeFiles/supermesh.dir/src/Precision.F90.o CMakeFiles/supermesh.dir/src/Quadtree_Intersection_Finder.F90.o CMakeFiles/supermesh.dir/src/R-Tree_Intersection_Finder_C++.cpp.o CMakeFiles/supermesh.dir/src/Read_Halos.F90.o CMakeFiles/supermesh.dir/src/Read_Halos_C++.cpp.o CMakeFiles/supermesh.dir/src/Read_Triangle.F90.o CMakeFiles/supermesh.dir/src/Supermesh.F90.o CMakeFiles/supermesh.dir/src/Tetrahedron_Intersection.F90.o CMakeFiles/supermesh.dir/src/Triangle_Intersection.F90.o CMakeFiles/supermesh.dir/src/Unittest_Tools.F90.o CMakeFiles/supermesh.dir/src/libsupermesh.F90.o CMakeFiles/supermesh.dir/src/tinystr.cpp.o CMakeFiles/supermesh.dir/src/tinyxml.cpp.o CMakeFiles/supermesh.dir/src/tinyxmlerror.cpp.o CMakeFiles/supermesh.dir/src/tinyxmlparser.cpp.o  -Wl,-rpath,/nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib:  /nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib/libmpi_usempif08.so  /nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib/libmpi_usempi_ignore_tkr.so  /nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib/libmpi_mpifh.so  /nix/store/515hf4dd9p5fpx2brxclavs3nxwjml76-openmpi-5.0.10/lib/libmpi.so  /nix/store/igmiypsq5604za7mnf4cf1kpscbbwf4s-libspatialindex-2.1.0/lib/libspatialindex.so  -lgfortran &amp;&amp; :
/nix/store/dj8h6m1k6mmd0ysnk874qzi17g9y8pcd-binutils-2.46/bin/ld.bfd: cannot find -lgfortran: No such file or directory
collect2: error: ld returned 1 exit status
[90/116] Building Fortran object CMakeFiles/test_interval_intersector.dir/src/tests/test_interval_intersector.F90.o
[91/116] Building Fortran object CMakeFiles/test_parallel_p1_inner_product_2d.dir/src/tests/test_parallel_p1_inner_product_2d.F90.o
[92/116] Building Fortran object CMakeFiles/test_element_intersector.dir/src/tests/test_element_intersector.F90.o
ninja: build stopped: subcommand failed.</pre>
