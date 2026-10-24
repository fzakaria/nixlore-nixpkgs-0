From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: 0.7.2 -> 0.7.2.post1
Date: Sat, 24 Oct 2026 13:51:03 +0000
Message-ID: <577979.c6385018935@nixpkgs.nixlore.dev>
In-Reply-To: <577979@nixpkgs.nixlore.dev>
References: <577979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577979#issuecomment-6385018935
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577979 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }' --additional-package python313Packages.flashinfer-jit-cache.gpuCheck --additional-package python314Packages.flashinfer-jit-cache.gpuCheck --additional-package python313Packages.flashinfer-python.gpuCheck --additional-package python314Packages.flashinfer-python.gpuCheck`
Commit: `be48a340e7ee8326557ee54fa00cc329a32fc128`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python313Packages.vllm-tt-plugin
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 7 packages built:

- python314Packages.flashinfer-python.gpuCheck
- python314Packages.flashinfer-jit-cache
- python314Packages.flashinfer-jit-cache.gpuCheck (python313Packages.flashinfer-jit-cache.gpuCheck)
- python313Packages.flashinfer-jit-cache
- python313Packages.flashinfer-python
- python314Packages.flashinfer-python
- python313Packages.flashinfer-python.gpuCheck
