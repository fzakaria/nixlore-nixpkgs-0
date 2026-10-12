From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: fix build
Date: Mon, 12 Oct 2026 17:20:28 +0000
Message-ID: <573256.c6129134388@nixpkgs.nixlore.dev>
In-Reply-To: <573256@nixpkgs.nixlore.dev>
References: <573256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573256#issuecomment-6129134388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573256 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package python314Packages.cuda-cccl.gpuCheck --additional-package python313Packages.cuda-cccl.gpuCheck`
Commit: `c7bb279df0e35cbced642d8c95b7cd20b5ca4fa4`

---
### `x86_64-linux`

  ✅ 4 packages built:

- python314Packages.cuda-cccl.gpuCheck
- python314Packages.cuda-cccl
- python313Packages.cuda-cccl
- python313Packages.cuda-cccl.gpuCheck
