From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Wed, 14 Oct 2026 23:15:13 +0000
Message-ID: <526691.c6180581613@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#issuecomment-6180581613
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526691 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python313Packages.flashinfer.gpuCheck --additional-package python314Packages.flashinfer.gpuCheck`
Commit: `eef0abb5274df8fb6f1b5d670bbf810fe57d4087`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- vllm
- python313Packages.vllm
- python314Packages.vllm
- python313Packages.vllm-tt-plugin
- python314Packages.kserve
- python313Packages.kserve
- python313Packages.torchrl

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.flashinfer.gpuCheck
- python314Packages.flashinfer.gpuCheck

  ✅ 2 packages built:

- python314Packages.flashinfer-python
- python313Packages.flashinfer-python
