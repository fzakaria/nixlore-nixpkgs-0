From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: add cuda 13.4 support
Date: Sun, 04 Oct 2026 15:11:00 +0000
Message-ID: <570116.c5981427428@nixpkgs.nixlore.dev>
In-Reply-To: <570116@nixpkgs.nixlore.dev>
References: <570116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570116#issuecomment-5981427428
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570116 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `9e05e5d577485d8ed14adb3e3d86912a3cc9e3de`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- python313Packages.vllm
- python314Packages.vllm
- vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 34 packages built:

- python313Packages.cuda-bindings
- python313Packages.nccl4py
- python313Packages.cuda-cccl
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cudnn-frontend
- python313Packages.numba-cuda
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.tokenspeed-mla
- python314Packages.cuda-bindings
- python313Packages.tokenspeed-mla-bin
- python314Packages.cuda-core
- python314Packages.cuda-cccl
- python313Packages.cuda-core
- python313Packages.nvidia-cutlass
- python314Packages.nccl4py
- python314Packages.flash-attn-4
- python314Packages.nvidia-cudnn-frontend
- python314Packages.nvidia-cutlass
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.flash-attn-4
- python314Packages.numba-cuda
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python314Packages.nvmath-python
- python313Packages.quack-kernels
- python314Packages.emerge
- python314Packages.quack-kernels
- python313Packages.nvmath-python
- python313Packages.emerge
- python313Packages.transformer-engine-jax
- python313Packages.transformer-engine
- python314Packages.transformer-engine-pytorch
- python313Packages.transformer-engine-pytorch
