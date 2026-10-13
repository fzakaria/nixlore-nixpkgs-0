From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-cutlass-dsl: 4.7.1 -> 4.8.0
Date: Tue, 13 Oct 2026 12:31:40 +0000
Message-ID: <573349.c6145602006@nixpkgs.nixlore.dev>
In-Reply-To: <573349@nixpkgs.nixlore.dev>
References: <573349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573349#issuecomment-6145602006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573349 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `5eeca8855ef385f9d0938564a6ec8b5f72710ea6`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- python313Packages.vllm
- vllm
- python313Packages.vllm-tt-plugin
- python314Packages.vllm
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 20 packages built:

- python313Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.flash-attn-4
- python313Packages.nvidia-cudnn-frontend
- python314Packages.nccl4py
- python314Packages.nvidia-cutlass-dsl-libs-base
- python314Packages.quack-kernels
- python314Packages.tokenspeed-mla-bin
- python314Packages.nvidia-cudnn-frontend
- python313Packages.tokenspeed-mla-bin
- python313Packages.nccl4py
- python314Packages.transformer-engine-pytorch
- python313Packages.transformer-engine
- python313Packages.transformer-engine-pytorch
- python314Packages.tokenspeed-mla
- python314Packages.flash-attn-4
- python313Packages.tokenspeed-mla
- python313Packages.transformer-engine-jax
- python313Packages.quack-kernels
