From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensubdiv: cleanup, fix build on CUDA 13
Date: Thu, 08 Oct 2026 19:50:08 +0000
Message-ID: <571724.c6067825357@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724#issuecomment-6067825357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571724 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package cudaPackages_13.pkgs.blender`
Commit: `ba585816b7653b4c1575a7a913fe064084906001`

---
### `x86_64-linux`

  ✅ 8 packages built:

- opensubdiv
- python313Packages.openusd
- python314Packages.openusd
- blender
- openusd
- blender-oneapi
- blendfarm
- cudaPackages_13.pkgs.blender
