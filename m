From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adios2: 2.10.2 -> 2.11.0
Date: Thu, 27 Nov 2025 22:06:44 +0000
Message-ID: <463788.c3587390238@nixpkgs.nixlore.dev>
In-Reply-To: <463788@nixpkgs.nixlore.dev>
References: <463788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463788#issuecomment-3587390238
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463788  -p adios2 -p vtk -p dolfinx -p python313Packages.fenics-dolfinx`
Commit: [`2ef6a6fba50c847eafe2ae7f249c370ae2a6b5a4`](https://github.com/NixOS/nixpkgs/commit/2ef6a6fba50c847eafe2ae7f249c370ae2a6b5a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ef6a6fba50c847eafe2ae7f249c370ae2a6b5a4..pull/463788/head))
Merge: [`9bae18c1940944b8b010ca983fa17bec72f584c3`](https://github.com/NixOS/nixpkgs/commit/9bae18c1940944b8b010ca983fa17bec72f584c3)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19745673315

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
<pre>rootdir: /nix/build/nix-17367-3369634983/source/python
configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1443 items / 2 skipped
collecting 2110 items / 3 skipped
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
