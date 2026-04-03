From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 364 -> 365
Date: Fri, 03 Apr 2026 03:55:32 +0000
Message-ID: <506166.c4181680437@nixpkgs.nixlore.dev>
In-Reply-To: <506166@nixpkgs.nixlore.dev>
References: <506166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506166#issuecomment-4181680437
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506166`
Commit: [`ce646dd5f92d15c36f5e21ddaaaf8eb938228570`](https://github.com/NixOS/nixpkgs/commit/ce646dd5f92d15c36f5e21ddaaaf8eb938228570) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce646dd5f92d15c36f5e21ddaaaf8eb938228570..pull/506166/head))
Merge: [`51ed71b1c52ddba5441106bea910c49c14e397a4`](https://github.com/NixOS/nixpkgs/commit/51ed71b1c52ddba5441106bea910c49c14e397a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23932874532

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506166-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6svwc1s2fd6la2c2b1r9h350sfil74l-gogh-365
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506166-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sw2vwzj38grkj6j6xlnzcbilb6lcrbn1-gogh-365
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506166-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/681p7r4349z8z5i6k3r98phpizv98nqq-gogh-365
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506166-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f8zlcnz2rnsf6c3qp5a49w9jdf8ggz5-gogh-365
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gogh
