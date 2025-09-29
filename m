From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Mon, 29 Sep 2025 02:52:33 +0000
Message-ID: <447054.c3344668435@nixpkgs.nixlore.dev>
In-Reply-To: <447054@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#issuecomment-3344668435
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447054`
Commit: [`7c683c8d16e2444c5fc4a1c93c9b8b6c0e5a5473`](https://github.com/NixOS/nixpkgs/commit/7c683c8d16e2444c5fc4a1c93c9b8b6c0e5a5473) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c683c8d16e2444c5fc4a1c93c9b8b6c0e5a5473..pull/447054/head))
Merge: [`d71ee4bc24dcf1683ba0d356c31aa979d06c5a4f`](https://github.com/NixOS/nixpkgs/commit/d71ee4bc24dcf1683ba0d356c31aa979d06c5a4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18084081648

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447054-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hn4nm3r888r5lj2apj8jkyljhlisjdcv-ghostscan-0-unstable-2025-09-28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447054-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/miv3i75kvjjpdif1rlhnj7mg70vncksr-ghostscan-0-unstable-2025-09-28
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447054-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bd86y6p3plqchqymbcvlg0nbh2jksa4x-ghostscan-0-unstable-2025-09-28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447054-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lwc0shhhz2jmsskxh29yyf4ln3cyyjb3-ghostscan-0-unstable-2025-09-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghostscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghostscan

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghostscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghostscan
