From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpiCheckPhaseHook: silence Open MPI rocm accelerator warning
Date: Mon, 23 Nov 2026 11:52:26 +0000
Message-ID: <590016.c7100197781@nixpkgs.nixlore.dev>
In-Reply-To: <590016@nixpkgs.nixlore.dev>
References: <590016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590016#issuecomment-7100197781
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignored `openfoam` as it takes 5 hours to build on hydra.  `sirius` `cp2k` depend on `SpFFT` which fails for reasons. `dcgm` and `prometheus-dcgm-exporter` aren't built by hydra.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package openfoam --skip-package-regex python313*`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- dcgm
- cp2k
- sirius
- prometheus-dcgm-exporter

  ✅ 41 packages built:

- arpack-mpi
- costa
- adios2
- catalyst
- dbcsr
- elpa
- getdp
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-store
- hypre
- kaminpar
- dolfinx
- libsupermesh
- mpiCheckPhaseHook
- mumps-mpi
- kagen
- neuron-mpi
- nwchem
- octopus
- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
- netgen
- parmmg
- petsc
- pflotran
- pnetcdf
- precice
- libmbd
- quantum-espresso
- scalapack
- scalapack-ilp64
- siesta
- siesta-mpi
- slepc
- superlu_dist
- paraview
- vtk-full
