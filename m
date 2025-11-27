From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metee: 6.0.2 -> 6.1.0
Date: Thu, 27 Nov 2025 18:06:49 +0000
Message-ID: <463778.c3586953145@nixpkgs.nixlore.dev>
In-Reply-To: <463778@nixpkgs.nixlore.dev>
References: <463778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463778#issuecomment-3586953145
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463778 -p adios2 -p vtk -p dolfinx -p python313Packages.fenics-dolfinx`
Commit: [`f73ed4daf687a7968dbdd3e3f13f783b023d0f32`](https://github.com/NixOS/nixpkgs/commit/f73ed4daf687a7968dbdd3e3f13f783b023d0f32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f73ed4daf687a7968dbdd3e3f13f783b023d0f32..pull/463778/head))
Merge: [`360601393bebf4e3443d603c636b3a63fa2403f9`](https://github.com/NixOS/nixpkgs/commit/360601393bebf4e3443d603c636b3a63fa2403f9)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19744551258

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- adios2
- dolfinx
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist (python313Packages.fenics-dolfinx.dist.dist)
- vtk

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- adios2
- dolfinx
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist (python313Packages.fenics-dolfinx.dist.dist)
- vtk

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- adios2
- vtk

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist (python313Packages.fenics-dolfinx.dist.dist)

  :white_check_mark: 3 packages built:

- adios2
- dolfinx
- vtk

---

Error logs: `aarch64-darwin`

python313Packages.fenics-dolfinx
<pre>rootdir: /nix/build/nix-6984-4248824363/source/python
configfile: pyproject.toml
collecting ...
collecting 734 items / 2 skipped
collecting 2047 items / 3 skipped
collecting 2871 items / 3 skipped
collected 2975 items / 3 skipped

unit/common/test_index_map.py ....s                                      [  0%]
unit/common/test_mpi.py ..                                               [  0%]
unit/common/test_public_api.py s                                         [  0%]
unit/common/test_scatterer.py ......                                     [  0%]
unit/common/test_timer.py ....                                           [  0%]
unit/common/test_version.py .                                            [  0%]
unit/fem/test_assemble_domains.py ...........                            [  1%]
unit/fem/test_assemble_mesh_independent_form.py ............             [  1%]
unit/fem/test_assemble_submesh.py ...................................... [  2%]
........................................x...                             [  4%]
unit/fem/test_assembler.py ............................................. [  5%]
.</pre>
