From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.quack-kernels: 0.5.3 -> 0.6.5, python3Packages.nvidia-cutlass-dsl: 4.6.0.dev0 -> 4.7.1, python3Packages.flash-attn-4: 4.0.0.beta20 -> 4.0.0.beta30
Date: Mon, 14 Sep 2026 21:50:02 +0000
Message-ID: <538374.c5671289182@nixpkgs.nixlore.dev>
In-Reply-To: <538374@nixpkgs.nixlore.dev>
References: <538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538374#issuecomment-5671289182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538374 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `e519cce9e637d92bda421749e658e84fc079a1b5`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- vllm
- python314Packages.vllm
- python313Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python313Packages.torchrl

  ✅ 14 packages built:

- python314Packages.nvidia-cutlass-dsl
- python314Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cutlass-dsl-libs-base
- python314Packages.flash-attn-4
- python314Packages.quack-kernels
- python314Packages.tokenspeed-mla-bin
- python314Packages.tokenspeed-mla
- python314Packages.nccl4py
- python313Packages.nccl4py
- python313Packages.tokenspeed-mla
- python313Packages.tokenspeed-mla-bin
- python313Packages.quack-kernels
- python313Packages.flash-attn-4
