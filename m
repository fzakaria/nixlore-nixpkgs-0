From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: 2.95.2 -> 2.95.3
Date: Tue, 08 Sep 2026 13:40:26 +0000
Message-ID: <559191.c5586062636@nixpkgs.nixlore.dev>
In-Reply-To: <559191@nixpkgs.nixlore.dev>
References: <559191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191#issuecomment-5586062636
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 559191 --package lixPackageSets.lix_2_95.lix --package lixPackageSets.lix_2_95.nix-eval-jobs`
Commit: [`e37fc35b7fa6dabeec887abf735972dca3b289dd`](https://github.com/NixOS/nixpkgs/commit/e37fc35b7fa6dabeec887abf735972dca3b289dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e37fc35b7fa6dabeec887abf735972dca3b289dd..pull/559191/head))
Merge: [`de8565b4133edb264d0c7eea980128244fbe8a59`](https://github.com/NixOS/nixpkgs/commit/de8565b4133edb264d0c7eea980128244fbe8a59)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/34231441506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/iq88gr8s1bypy9y68mlxnxx1f8f6wrwz-lix-2.95.3 \
  /nix/store/jn1ad6sq1ixg41sfd0f48wjn8lc783wx-lix-2.95.3-doc \
  /nix/store/zp6px4m2r7mfdnjahyp2ri9nlnw4i9wy-lix-2.95.3-devdoc \
  /nix/store/m7d62b8gx0mxlwvkmkg241lp2arbzmba-lix-2.95.3-man \
  /nix/store/jfy37iyh2v7p4yv7fx9afmrsyrr956kx-nix-eval-jobs-2.95.3 \
  /nix/store/xczjjzqbmkn4a35cqpcjp2pk0mw4fjnl-lix-2.95.3-dev \
  /nix/store/z99gmwc0r0894djwv0l2g64jyvdicy7q-lix-2.95.3-debug
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- lixPackageSets.lix_2_95.lix
- lixPackageSets.lix_2_95.nix-eval-jobs
