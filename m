From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: 0.6.0 -> 0.7.0
Date: Thu, 03 Dec 2026 09:07:56 +0000
Message-ID: <596824.c7373220450@nixpkgs.nixlore.dev>
In-Reply-To: <596824@nixpkgs.nixlore.dev>
References: <596824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596824#issuecomment-7373220450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596824 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }'`
Commit: `1b94eb2c690872f5a0269cc64c9cd7be20adcd47`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- python313Packages.vllm
- vllm
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python313Packages.torchrl

  ✅ 6 packages built:

- python313Packages.nccl4py
- python314Packages.nccl4py
- python313Packages.flashinfer-python
- python313Packages.flashinfer-jit-cache
- python314Packages.flashinfer-python
- python314Packages.flashinfer-jit-cache
