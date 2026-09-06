From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Sun, 06 Sep 2026 10:47:49 +0000
Message-ID: <560004.c5558712242@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004#issuecomment-5558712242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560004 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13.pkgs.python314Packages.jax --package cudaPackages_13.pkgs.python313Packages.jax`
Commit: `ed9e9604578df6345ef2204b8fdde136acd0cde8`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages_13.pkgs.python313Packages.jax
- cudaPackages_13.pkgs.python314Packages.jax
