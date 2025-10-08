From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 6.0.2 -> 6.1
Date: Wed, 08 Oct 2025 08:26:55 +0000
Message-ID: <449759.c3380338691@nixpkgs.nixlore.dev>
In-Reply-To: <449759@nixpkgs.nixlore.dev>
References: <449759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449759#issuecomment-3380338691
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449759`
Commit: `d2c1d40ef4ee989be16d94e8560143bdc1976d40`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- appcsxcad
- cloudcompare
- csxcad
- meshlab
- meshlab-unstable
- openems
- python312Packages.cgal
- python312Packages.cgal.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.cgal
- python313Packages.cgal.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- qcsxcad
- qcsxcad.dev

  :white_check_mark: 15 packages built:

- cgal
- colmap
- colmapWithCuda
- gplates
- kagen
- openmvs
- openscad-unstable
- python312Packages.graph-tool
- python312Packages.gudhi
- python312Packages.gudhi.dist
- python313Packages.graph-tool
- python313Packages.gudhi
- python313Packages.gudhi.dist
- sfcgal
- valeronoi

---

Error logs: `x86_64-linux`

cloudcompare
<pre>-- Install shared library: CCAppCommon
-- Install shared library: CC_FBO_LIB
-- Install shared library: CCPluginAPI
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
CMake Error at libs/qCC_db/extern/CCCoreLib/extern/nanoflann/CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

python312Packages.cgal
<pre>[ 85%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Convex_hull_3.so
[ 85%] Built target CGAL_Convex_hull_3_python
[ 85%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Classification.so
[ 85%] Built target CGAL_Classification_python
[ 86%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Kernel.so
[ 86%] Built target CGAL_Kernel_python
[ 87%] Linking CXX shared module ../../build-python/CGAL/_CGAL_AABB_tree.so
[ 87%] Built target CGAL_AABB_tree_python
[ 88%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Alpha_wrap_3.so
[ 88%] Built target CGAL_Alpha_wrap_3_python
[ 89%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Surface_mesher.so
[ 89%] Built target CGAL_Surface_mesher_python
[ 90%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Point_set_processing_3.so
[ 90%] Built target CGAL_Point_set_processing_3_python
[ 91%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Polygon_mesh_processing.so
[ 91%] Built target CGAL_Polygon_mesh_processing_python
make: *** [Makefile:146: all] Error 2
error: command &#x27;/nix/store/abv0zw17m9nn15j49mj4pny7jmdw0mnc-python3.12-cmake-4.1.1/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.cgal
<pre>[ 87%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Kernel.so
[ 87%] Built target CGAL_Kernel_python
[ 88%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Alpha_shape_2.so
[ 88%] Built target CGAL_Alpha_shape_2_python
[ 89%] Linking CXX shared module ../../build-python/CGAL/_CGAL_AABB_tree.so
[ 89%] Built target CGAL_AABB_tree_python
[ 90%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Alpha_wrap_3.so
[ 90%] Built target CGAL_Alpha_wrap_3_python
[ 91%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Voronoi_diagram_2.so
[ 91%] Built target CGAL_Voronoi_diagram_2_python
[ 92%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Point_set_processing_3.so
[ 92%] Built target CGAL_Point_set_processing_3_python
[ 92%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Mesh_3.so
[ 92%] Built target CGAL_Mesh_3_python
[ 93%] Linking CXX shared module ../../build-python/CGAL/_CGAL_Polygon_mesh_processing.so
[ 93%] Built target CGAL_Polygon_mesh_processing_python
make: *** [Makefile:146: all] Error 2
error: command &#x27;/nix/store/isw80hwic1hl826knr2kkd0j25hrs3yq-python3.13-cmake-4.1.1/bin/cmake&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
