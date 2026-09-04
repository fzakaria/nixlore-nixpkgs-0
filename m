From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: fix build with pytorch 2.13
Date: Fri, 04 Sep 2026 16:00:35 +0000
Message-ID: <559741.c5543141441@nixpkgs.nixlore.dev>
In-Reply-To: <559741@nixpkgs.nixlore.dev>
References: <559741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559741#issuecomment-5543141441
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559741 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `05b835b7d2532c7be3d7d855c6b5598fd08b5c36`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- python314Packages.kserve
- python314Packages.vllm
- vllm

  :x: 1 package failed to build:

- python313Packages.unsloth

  :white_check_mark: 5 packages built:

- mistral-inference
- python313Packages.mistral-inference
- python313Packages.xformers
- python314Packages.mistral-inference
- python314Packages.xformers
