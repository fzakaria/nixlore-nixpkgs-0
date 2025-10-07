From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Tue, 07 Oct 2025 13:09:33 +0000
Message-ID: <448965.c3376825270@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#issuecomment-3376825270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448965 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `b1cef6ca8d5dc66099a5f17f26724a1175a0ed72`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- nixpkgs-manual
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vllm
- python313Packages.vllm.dist
