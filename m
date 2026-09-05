From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Sat, 05 Sep 2026 15:48:45 +0000
Message-ID: <560004.c5552945201@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004#issuecomment-5552945201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560004 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package cudaPackages_13.pkgs.python313Packages.jax --package cudaPackages_13.pkgs.python314Packages.jax`
Commit: `12b2ee6c1964f3600d821e8f1bce748d671934fd`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cudaPackages_13.pkgs.python313Packages.jax
- cudaPackages_13.pkgs.python314Packages.jax
