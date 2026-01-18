From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fenics-ufl: 2025.2.0 -> 2025.2.1
Date: Sun, 18 Jan 2026 13:51:33 +0000
Message-ID: <457063.c3765312542@nixpkgs.nixlore.dev>
In-Reply-To: <457063@nixpkgs.nixlore.dev>
References: <457063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457063#issuecomment-3765312542
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457063`
Commit: [`151486a79616181edaec5fd0be548bf1436602f8`](https://github.com/NixOS/nixpkgs/commit/151486a79616181edaec5fd0be548bf1436602f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/151486a79616181edaec5fd0be548bf1436602f8..pull/457063/head))
Merge: [`5b9378f3d6fb1bdfcd56f33bac11a5e9526e9362`](https://github.com/NixOS/nixpkgs/commit/5b9378f3d6fb1bdfcd56f33bac11a5e9526e9362)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21112016545

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- dolfinx
- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.fenics-ufl
- python313Packages.fenics-ufl.dist
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.firedrake.dist
- python314Packages.fenics-basix
- python314Packages.fenics-basix.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.fenics-ffcx
- python314Packages.fenics-ffcx.dist
- python314Packages.fenics-ufl
- python314Packages.fenics-ufl.dist
- python314Packages.firedrake
- python314Packages.firedrake-fiat
- python314Packages.firedrake-fiat.dist
- python314Packages.firedrake.dist

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- dolfinx
- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.fenics-ufl
- python313Packages.fenics-ufl.dist
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.firedrake.dist
- python314Packages.fenics-basix
- python314Packages.fenics-basix.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.fenics-ffcx
- python314Packages.fenics-ffcx.dist
- python314Packages.fenics-ufl
- python314Packages.fenics-ufl.dist
- python314Packages.firedrake
- python314Packages.firedrake-fiat
- python314Packages.firedrake-fiat.dist
- python314Packages.firedrake.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 16 packages built:

- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.fenics-ufl
- python313Packages.fenics-ufl.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python314Packages.fenics-basix
- python314Packages.fenics-basix.dist
- python314Packages.fenics-ffcx
- python314Packages.fenics-ffcx.dist
- python314Packages.fenics-ufl
- python314Packages.fenics-ufl.dist
- python314Packages.firedrake-fiat
- python314Packages.firedrake-fiat.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist

  :white_check_mark: 21 packages built:

- dolfinx
- python313Packages.fenics-basix
- python313Packages.fenics-basix.dist
- python313Packages.fenics-ffcx
- python313Packages.fenics-ffcx.dist
- python313Packages.fenics-ufl
- python313Packages.fenics-ufl.dist
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.firedrake.dist
- python314Packages.fenics-basix
- python314Packages.fenics-basix.dist
- python314Packages.fenics-ffcx
- python314Packages.fenics-ffcx.dist
- python314Packages.fenics-ufl
- python314Packages.fenics-ufl.dist
- python314Packages.firedrake
- python314Packages.firedrake-fiat
- python314Packages.firedrake-fiat.dist
- python314Packages.firedrake.dist

---

Error logs: `aarch64-darwin`

python313Packages.fenics-dolfinx
<pre>configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1659 items / 2 skipped
collecting 2110 items / 3 skipped
collecting 2914 items / 3 skipped
collected 2976 items / 3 skipped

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

python314Packages.fenics-dolfinx
<pre>configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1659 items / 2 skipped
collecting 2110 items / 3 skipped
collecting 2872 items / 3 skipped
collected 2976 items / 3 skipped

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
