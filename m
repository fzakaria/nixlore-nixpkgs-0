From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cuda-*: build with cython_3_2
Date: Wed, 21 Oct 2026 12:21:04 +0000
Message-ID: <575576.c6315762835@nixpkgs.nixlore.dev>
In-Reply-To: <575576@nixpkgs.nixlore.dev>
References: <575576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575576#issuecomment-6315762835
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575576 --extra-nixpkgs-config '{ cudaCapabilities = [ "12.1" ]; cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `c7701f012dd1b713306723ab501652e8b3ee813e`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python314Packages.emerge
- python313Packages.emerge

  ✅ 40 packages built:

- python313Packages.cuda-bindings
- python313Packages.cuda-core
- python313Packages.nvmath-python
- python314Packages.cuda-bindings
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.cupti-python
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python314Packages.cuda-core
- python314Packages.nvidia-cudnn-frontend
- python314Packages.cupti-python
- python313Packages.cuda-cccl
- python314Packages.cuda-cccl
- python314Packages.nccl4py
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cudnn-frontend
- python313Packages.nccl4py
- python314Packages.nvmath-python
- python313Packages.numba-cuda
- python314Packages.torch-bin
- python313Packages.torch-bin
- python314Packages.torchvision-bin
- python313Packages.torchaudio-bin
- python313Packages.torchvision-bin
- python314Packages.numba-cuda
- python314Packages.torchaudio-bin
- python314Packages.quack-kernels
- python314Packages.flash-attn-4
- python314Packages.tokenspeed-mla-bin
- python314Packages.flashinfer-python
- python314Packages.transformer-engine-pytorch
- python314Packages.nvidia-cutlass
- python314Packages.tokenspeed-mla
- python313Packages.nvidia-cutlass
- python313Packages.tokenspeed-mla-bin
- python313Packages.quack-kernels
- python313Packages.flash-attn-4
- python313Packages.tokenspeed-mla
- python313Packages.transformer-engine-pytorch
- python313Packages.flashinfer-python
