From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.vllm: fix CUDA build
Date: Thu, 10 Dec 2026 09:20:15 +0000
Message-ID: <599214.c7581228845@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214#issuecomment-7581228845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599214 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "12.1a" ]; }'`
Commit: `19600d0d3e008593a35cb6a0905d48f6390b858c`

---
### `aarch64-linux`

  ✅ 27 packages built:

- python313Packages.nccl4py
- python314Packages.nvidia-cutlass-dsl
- python314Packages.nccl4py
- python313Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cudnn-frontend
- python313Packages.nvidia-cudnn-frontend
- python314Packages.quack-kernels
- python314Packages.tokenspeed-mla
- python314Packages.flash-attn-4
- python313Packages.tokenspeed-mla
- python314Packages.flashinfer-python
- python314Packages.flashinfer-jit-cache
- python313Packages.quack-kernels
- python314Packages.tokenspeed-mla-bin
- python313Packages.flashinfer-python
- python313Packages.flashinfer-jit-cache
- python313Packages.flash-attn-4
- python314Packages.nvidia-cutlass-operators
- vllm
- python313Packages.tokenspeed-mla-bin
- python313Packages.vllm
- python313Packages.nvidia-cutlass-operators
- python314Packages.vllm
- python314Packages.transformer-engine-pytorch
- python313Packages.kserve
- python313Packages.transformer-engine-pytorch
- python314Packages.kserve
