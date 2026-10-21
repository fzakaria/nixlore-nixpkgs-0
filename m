From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: 0.7.1 -> 0.7.2
Date: Wed, 21 Oct 2026 09:01:17 +0000
Message-ID: <574635.c6312154798@nixpkgs.nixlore.dev>
In-Reply-To: <574635@nixpkgs.nixlore.dev>
References: <574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574635#issuecomment-6312154798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574635 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python314Packages.flashinfer-python.gpuCheck --additional-package python313Packages.flashinfer-python.gpuCheck`
Commit: `4301d4c1c7947c30ca5b5dcd433deaa5177ac29a`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- python313Packages.vllm
- python314Packages.vllm
- vllm
- python313Packages.vllm-tt-plugin
- python313Packages.kserve
- python314Packages.kserve
- python313Packages.torchrl

  ✅ 4 packages built:

- python314Packages.flashinfer-python
- python313Packages.flashinfer-python
- python314Packages.flashinfer-python.gpuCheck
- python313Packages.flashinfer-python.gpuCheck
