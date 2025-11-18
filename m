From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Tue, 18 Nov 2025 20:27:05 +0000
Message-ID: <462071.c3549463875@nixpkgs.nixlore.dev>
In-Reply-To: <462071@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#issuecomment-3549463875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462071`
Commit: [`70f8fa6e126842d93425e7828fda35cff28463eb`](https://github.com/NixOS/nixpkgs/commit/70f8fa6e126842d93425e7828fda35cff28463eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70f8fa6e126842d93425e7828fda35cff28463eb..pull/462071/head))
Merge: [`0253e4976458ea9a45a11a1782886b76ee422925`](https://github.com/NixOS/nixpkgs/commit/0253e4976458ea9a45a11a1782886b76ee422925)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19479805981

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72w67835w0x2j3ddhjmv83aiikl9jl9d-drawy-1.0.0-alpha-unstable-2025-11-17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cyby4058fi0j05bcdx3qnnp4gdbnjw4-drawy-1.0.0-alpha-unstable-2025-11-17
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462071-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10xrwh5k2y2dmyk2l2r54xmbi2966slq-drawy-1.0.0-alpha-unstable-2025-11-17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462071-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50sa884zra9hbm80vax92ldkqj3h7dsb-drawy-1.0.0-alpha-unstable-2025-11-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drawy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drawy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- drawy
