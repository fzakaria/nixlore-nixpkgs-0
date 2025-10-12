From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corto: fix build with cmake4
Date: Sun, 12 Oct 2025 23:26:55 +0000
Message-ID: <451489.c3395462744@nixpkgs.nixlore.dev>
In-Reply-To: <451489@nixpkgs.nixlore.dev>
References: <451489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451489#issuecomment-3395462744
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451489`
Commit: [`516179d46b4f7e64d88c4da4994703e3977f0a35`](https://github.com/NixOS/nixpkgs/commit/516179d46b4f7e64d88c4da4994703e3977f0a35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/516179d46b4f7e64d88c4da4994703e3977f0a35..pull/451489/head))
Merge: [`5b73a3f4c6525fe9dde1fcd6055987cbc3d86d7a`](https://github.com/NixOS/nixpkgs/commit/5b73a3f4c6525fe9dde1fcd6055987cbc3d86d7a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18450786356

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- meshlab-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 2 packages built:

- corto
- meshlab

---

Error logs: `x86_64-linux`

meshlab-unstable
<pre>  /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:430 (message)
  src/cmake/FindLib3ds.cmake:30 (find_package_handle_standard_args)
  src/external/lib3ds.cmake:9 (find_package)
  src/external/CMakeLists.txt:56 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found LIB3DS: /nix/store/1fmv1ip6i153v0nddc1zhc294qb7h7is-lib3ds-1.3.0/include
-- - lib3ds - using system-provided library
-- - Lib3MF - Using downloaded Lib3MF sources
CMake Error at src/external/downloads/lib3mf-2.3.2/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

python312Packages.pymeshlab
<pre>-- - meshlabplugins/filter_sketchfab
-- - meshlabplugins/filter_ssynth
-- Skipping filter_ssynth - missing structure-synth sources.
-- - meshlabplugins/filter_texture
-- - meshlabplugins/filter_texture_defragmentation
-- - meshlabplugins/filter_trioptimize
-- - meshlabplugins/filter_unsharp
-- - meshlabplugins/filter_voronoi
-- PyMeshLab version: 2023.12
CMake Error at src/pymeshlab/pybind11/CMakeLists.txt:8 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- meshlab-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 2 packages built:

- corto
- meshlab

---

Error logs: `aarch64-linux`

meshlab-unstable
<pre>  /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:430 (message)
  src/cmake/FindLib3ds.cmake:30 (find_package_handle_standard_args)
  src/external/lib3ds.cmake:9 (find_package)
  src/external/CMakeLists.txt:56 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found LIB3DS: /nix/store/g2fayj8rgyjr90m7aqskzldw3pn9hd7r-lib3ds-1.3.0/include
-- - lib3ds - using system-provided library
-- - Lib3MF - Using downloaded Lib3MF sources
CMake Error at src/external/downloads/lib3mf-2.3.2/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

python312Packages.pymeshlab
<pre>-- - meshlabplugins/filter_sketchfab
-- - meshlabplugins/filter_ssynth
-- Skipping filter_ssynth - missing structure-synth sources.
-- - meshlabplugins/filter_texture
-- - meshlabplugins/filter_texture_defragmentation
-- - meshlabplugins/filter_trioptimize
-- - meshlabplugins/filter_unsharp
-- - meshlabplugins/filter_voronoi
-- PyMeshLab version: 2023.12
CMake Error at src/pymeshlab/pybind11/CMakeLists.txt:8 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- meshlab
- meshlab-unstable

  :white_check_mark: 1 package built:

- corto

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- meshlab
- meshlab-unstable

  :white_check_mark: 1 package built:

- corto
