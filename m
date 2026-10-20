From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: 2.55.0 -> 2.56.0
Date: Tue, 20 Oct 2026 03:58:20 +0000
Message-ID: <574992.c6283033339@nixpkgs.nixlore.dev>
In-Reply-To: <574992@nixpkgs.nixlore.dev>
References: <574992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574992#issuecomment-6283033339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574992`
Commit: [`b2a8369e3f2b9a9d2c7a70cd29180418f2bf72ad`](https://github.com/NixOS/nixpkgs/commit/b2a8369e3f2b9a9d2c7a70cd29180418f2bf72ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2a8369e3f2b9a9d2c7a70cd29180418f2bf72ad..pull/574992/head))
Merge: [`8ea8931e7af8dce51a7b25ab2839a1ac7f51990c`](https://github.com/NixOS/nixpkgs/commit/8ea8931e7af8dce51a7b25ab2839a1ac7f51990c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366040727/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bchijlna6kvzfbcj0ffwnb3s9yrx3zls-temporal-ui-server-2.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2zcylbnl098qmh9yx5pyhw965vykxd3i-temporal-ui-server-2.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- temporal-ui-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- temporal-ui-server

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- temporal-ui-server
