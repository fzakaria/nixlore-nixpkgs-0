From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: 3.18 -> 3.22
Date: Tue, 27 Jan 2026 00:58:27 +0000
Message-ID: <483537.c3802525141@nixpkgs.nixlore.dev>
In-Reply-To: <483537@nixpkgs.nixlore.dev>
References: <483537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483537#issuecomment-3802525141
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483537`
Commit: [`070fe7a514aa76ce296ffa4b82074dd606200e96`](https://github.com/NixOS/nixpkgs/commit/070fe7a514aa76ce296ffa4b82074dd606200e96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/070fe7a514aa76ce296ffa4b82074dd606200e96..pull/483537/head))
Merge: [`722a91d85e04585ea64a8b7bdfd65d88b6371931`](https://github.com/NixOS/nixpkgs/commit/722a91d85e04585ea64a8b7bdfd65d88b6371931)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21378788282

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- dolfinx
- kahip
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.kahip
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.kahip

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- dolfinx
- kahip
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.kahip
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.kahip

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- kahip
- python313Packages.kahip
- python314Packages.kahip

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist

  :white_check_mark: 4 packages built:

- dolfinx
- kahip
- python313Packages.kahip
- python314Packages.kahip

---

Error logs: `aarch64-darwin`

python313Packages.fenics-dolfinx
<pre>configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1685 items / 3 skipped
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
collecting 1685 items / 3 skipped
collecting 2110 items / 3 skipped
collecting 2917 items / 3 skipped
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
