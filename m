From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbeaker-cli: 44.0.2 -> 44.0.5
Date: Thu, 12 Nov 2026 14:48:45 +0000
Message-ID: <587128.c6826869400@nixpkgs.nixlore.dev>
In-Reply-To: <587128@nixpkgs.nixlore.dev>
References: <587128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587128#issuecomment-6826869400
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587128`
Commit: [`d8a887bf929a853bf335978ca72efea2fb225098`](https://github.com/NixOS/nixpkgs/commit/d8a887bf929a853bf335978ca72efea2fb225098) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8a887bf929a853bf335978ca72efea2fb225098..pull/587128/head))
Merge: [`972d52728e6ba43969496b28d88f4eb195030e8f`](https://github.com/NixOS/nixpkgs/commit/972d52728e6ba43969496b28d88f4eb195030e8f)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/43233324967/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hvgc0dnmf19aaq2wkyqzrwqbi0569w98-gitbeaker-cli-44.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/n1412msdwfrka1hiaicwv6xfjg9wm3b3-gitbeaker-cli-44.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/nxsj6q1d69dxcmxykffmifs599z6dpwz-gitbeaker-cli-44.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitbeaker-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitbeaker-cli
