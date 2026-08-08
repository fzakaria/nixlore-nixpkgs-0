From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: fix build on darwin
Date: Sat, 08 Aug 2026 17:05:01 +0000
Message-ID: <550476.c5227146850@nixpkgs.nixlore.dev>
In-Reply-To: <550476@nixpkgs.nixlore.dev>
References: <550476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550476#issuecomment-5227146850
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550476`
Commit: [`bd49ab022eecb9a8a7b750886ff4c81e3a3991e6`](https://github.com/NixOS/nixpkgs/commit/bd49ab022eecb9a8a7b750886ff4c81e3a3991e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd49ab022eecb9a8a7b750886ff4c81e3a3991e6..pull/550476/head))
Merge: [`2d54b69b6168c0374f37b829b7ecc51c337cbeae`](https://github.com/NixOS/nixpkgs/commit/2d54b69b6168c0374f37b829b7ecc51c337cbeae)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/31258330886/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages still failing to build (also failed on master):

- python313Packages.baselines
- python313Packages.pyprecice
- python314Packages.pyprecice
:white_check_mark: 26 packages built:

- netgen (python314Packages.netgen-mesher)
- neuron-mpi
- paraview
- python313Packages.adios2
- python313Packages.catalyst
- python313Packages.dask-mpi
- python313Packages.fenics-dolfinx
- python313Packages.firedrake
- python313Packages.h5py-mpi
- python313Packages.hoomd-blue
- python313Packages.mpi-pytest
- python313Packages.mpi4py
- python313Packages.netgen-mesher
- python313Packages.nifty8
- python314Packages.adios2
- python314Packages.catalyst
- python314Packages.dask-mpi
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.h5py-mpi
- python314Packages.hoomd-blue
- python314Packages.mpi-pytest
- python314Packages.mpi4py
- python314Packages.nifty8
- tests.config-nix-unit
- vtk-full
