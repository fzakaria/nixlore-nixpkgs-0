From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: fix tests with cuda 13.4
Date: Sat, 10 Oct 2026 23:03:41 +0000
Message-ID: <572628.c6103129508@nixpkgs.nixlore.dev>
In-Reply-To: <572628@nixpkgs.nixlore.dev>
References: <572628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572628#issuecomment-6103129508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572628 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13.pkgs.python313Packages.cuda-bindings.gpuCheck --package cudaPackages_13.pkgs.python314Packages.cuda-bindings.gpuCheck`
Commit: `e9cd6b8f03eb2f5f6ea1c8b4208b95d59fc701b2`

---
### `x86_64-linux`

  ✅ 2 packages built:

- cudaPackages_13.pkgs.python314Packages.cuda-bindings.gpuCheck
- cudaPackages_13.pkgs.python313Packages.cuda-bindings.gpuCheck
