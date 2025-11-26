From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypre: 2.33.0 -> 3.0.0
Date: Wed, 26 Nov 2025 22:45:32 +0000
Message-ID: <453393.c3583459334@nixpkgs.nixlore.dev>
In-Reply-To: <453393@nixpkgs.nixlore.dev>
References: <453393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453393#issuecomment-3583459334
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453393`
Commit: [`63e5b8c129bba9a881f1e3fc7e7d1fe24f7247cb`](https://github.com/NixOS/nixpkgs/commit/63e5b8c129bba9a881f1e3fc7e7d1fe24f7247cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63e5b8c129bba9a881f1e3fc7e7d1fe24f7247cb..pull/453393/head))
Merge: [`8b63225c2e77ea696ddf7107371e2a6f977e3939`](https://github.com/NixOS/nixpkgs/commit/8b63225c2e77ea696ddf7107371e2a6f977e3939)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19717668173

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- dolfinx
- getdp
- hypre
- hypre.dev
- petsc
- pflotran
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- dolfinx
- getdp
- hypre
- hypre.dev
- petsc
- pflotran
- precice
- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python312Packages.slepc4py
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hypre
- hypre.dev

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.fenics-dolfinx
- python312Packages.fenics-dolfinx.dist
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist

  :white_check_mark: 21 packages built:

- dolfinx
- hypre
- hypre.dev
- petsc
- pflotran
- precice
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.petsc4py
- python312Packages.petsctools
- python312Packages.petsctools.dist
- python312Packages.slepc4py
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.petsc4py
- python313Packages.petsctools
- python313Packages.petsctools.dist
- python313Packages.pyprecice
- python313Packages.pyprecice.dist
- python313Packages.slepc4py
- slepc

---

Error logs: `aarch64-darwin`

python312Packages.fenics-dolfinx
<pre>rootdir: /nix/build/nix-5428-107480183/source/python
configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1685 items / 3 skipped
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

python313Packages.fenics-dolfinx
<pre>collecting ...
collecting 153 items
collecting 1443 items / 2 skipped
collecting 1869 items / 3 skipped
collecting 2110 items / 3 skipped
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
