From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-python: 0.7.1 -> 0.7.2
Date: Wed, 21 Oct 2026 07:24:48 +0000
Message-ID: <574635.c6310481664@nixpkgs.nixlore.dev>
In-Reply-To: <574635@nixpkgs.nixlore.dev>
References: <574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574635#issuecomment-6310481664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574635 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --tests`
Commit: `4301d4c1c7947c30ca5b5dcd433deaa5177ac29a`

---
### `x86_64-linux`

  ⏩ 8 packages marked as broken and skipped:

- python313Packages.vllm
- vllm
- python313Packages.vllm-tt-plugin
- python314Packages.vllm
- python314Packages.kserve
- python313Packages.kserve
- python313Packages.vllm-tt-plugin.tests.vllm-tt-plugin-can-be-loaded-by-vllm
- python313Packages.torchrl

  ✅ 2 packages built:

- python314Packages.flashinfer-python
- python313Packages.flashinfer-python
