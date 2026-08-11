From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 11:35:58 +0000
Message-ID: <551032.c5252625830@nixpkgs.nixlore.dev>
In-Reply-To: <551032@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#issuecomment-5252625830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551032 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `e1691f1c4d9b1ab5df71a64b1cf32eae039f267e`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tebreak

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- python314Packages.kserve
- python314Packages.vllm
- vllm

  :white_check_mark: 31 packages built:

- alpaca
- backgroundremover
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.cupy
- python313Packages.deepspeed
- python313Packages.emerge
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.pymatting
- python313Packages.rembg
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tianshou
- python313Packages.vmas
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.cupy
- python314Packages.deepspeed
- python314Packages.emerge
- python314Packages.pymatting
- python314Packages.rembg
- python314Packages.scanpy
- python314Packages.scikit-bio
- rembg
