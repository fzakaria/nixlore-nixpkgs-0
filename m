From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiny-cuda-nn: cleanup, fix build with CUDA 13
Date: Thu, 08 Oct 2026 09:57:08 +0000
Message-ID: <571633.c6057351489@nixpkgs.nixlore.dev>
In-Reply-To: <571633@nixpkgs.nixlore.dev>
References: <571633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571633#issuecomment-6057351489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571633 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13.pkgs.tiny-cuda-nn --package tiny-cuda-nn --package python3Packages.tiny-cuda-nn --package cudaPackages_13.pkgs.python3Packages.tiny-cuda-nn`
Commit: `f793c9daafcff80f409f0da1afd82cea4458be5d`

---
### `x86_64-linux`

  ✅ 4 packages built:

- tiny-cuda-nn
- cudaPackages_13.pkgs.tiny-cuda-nn
- python3Packages.tiny-cuda-nn
- cudaPackages_13.pkgs.python3Packages.tiny-cuda-nn
