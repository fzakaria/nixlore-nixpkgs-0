From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stacer: fix cmake 4 build, modernize, move to by-name
Date: Mon, 20 Oct 2025 22:05:56 +0000
Message-ID: <454007.c3423898094@nixpkgs.nixlore.dev>
In-Reply-To: <454007@nixpkgs.nixlore.dev>
References: <454007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454007#issuecomment-3423898094
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454007`
Commit: [`98ff0953e267e9b60d3d29711ccb4bfab8169d3d`](https://github.com/NixOS/nixpkgs/commit/98ff0953e267e9b60d3d29711ccb4bfab8169d3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98ff0953e267e9b60d3d29711ccb4bfab8169d3d..pull/454007/head))
Merge: [`fe2edf2d92492af985016d0a9a8806cd3461d92b`](https://github.com/NixOS/nixpkgs/commit/fe2edf2d92492af985016d0a9a8806cd3461d92b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18666028831

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mq84dasclsy4h74i2162l37m6mf86688-stacer-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b2gjr6vd0wkbbh6pvaii61f92j5dcccr-stacer-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stacer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stacer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
