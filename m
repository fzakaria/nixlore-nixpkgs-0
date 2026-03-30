From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Mon, 30 Mar 2026 07:49:04 +0000
Message-ID: <504917.c4152967040@nixpkgs.nixlore.dev>
In-Reply-To: <504917@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#issuecomment-4152967040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504917`
Commit: [`d3715e1f6d61cc9575a67f736e1814718533e27c`](https://github.com/NixOS/nixpkgs/commit/d3715e1f6d61cc9575a67f736e1814718533e27c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3715e1f6d61cc9575a67f736e1814718533e27c..pull/504917/head))
Merge: [`3f3c4d34af7dabee0e77b3069362271cb1a74068`](https://github.com/NixOS/nixpkgs/commit/3f3c4d34af7dabee0e77b3069362271cb1a74068)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23733344648

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504917-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i3xkkbam93bi5jkdx50flic5hjvrqi14-miasma-0.1.18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504917-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jsbw5haiy3cjcydcvcz3kcrqi7cyc1y-miasma-0.1.18
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504917-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgbkhdwbsn3q1f9411jmq32lkvarmqfg-miasma-0.1.18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504917-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/20ml8y7z2ary0lv54c2y1m9zmiwvfc8z-miasma-0.1.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miasma

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miasma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- miasma
