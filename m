From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenspeed-triton: patch CMakeLists to fix build failure
Date: Thu, 06 Aug 2026 14:32:57 +0000
Message-ID: <549770.c5206098840@nixpkgs.nixlore.dev>
In-Reply-To: <549770@nixpkgs.nixlore.dev>
References: <549770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549770#issuecomment-5206098840
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549770 --extra-nixpkgs-config '{ cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `0f2460d8751dd331e4598e2b75215c046e0c5e20`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- python314Packages.kserve
- python314Packages.vllm
- vllm

  :white_check_mark: 6 packages built:

- python313Packages.tokenspeed-mla
- python313Packages.tokenspeed-mla-bin
- python313Packages.tokenspeed-triton
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python314Packages.tokenspeed-triton
