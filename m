From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 2.10.0 -> 2.11.0
Date: Sat, 07 Nov 2026 07:27:25 +0000
Message-ID: <584223.c6703911512@nixpkgs.nixlore.dev>
In-Reply-To: <584223@nixpkgs.nixlore.dev>
References: <584223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584223#issuecomment-6703911512
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584223`
Commit: [`e02b0dc05eb722cec9ea55d0bf9bc748613b3c87`](https://github.com/NixOS/nixpkgs/commit/e02b0dc05eb722cec9ea55d0bf9bc748613b3c87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e02b0dc05eb722cec9ea55d0bf9bc748613b3c87..pull/584223/head))
Merge: [`da3a37a78c02d481525eb1792c2171f00889dae5`](https://github.com/NixOS/nixpkgs/commit/da3a37a78c02d481525eb1792c2171f00889dae5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350990820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7x6f2isn09q5rh9iqp63ijmn1mry76wy-goredo-2.11.0 \
  /nix/store/c1n4612bgrp4w97pwrw2ly2449g8c2hi-goredo-2.11.0-info
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kygcg5zj451vphljf68d8wqmnqd3wrdy-goredo-2.11.0 \
  /nix/store/9z8v223ykjp5fkf3kl0a5j7j3cm92brq-goredo-2.11.0-info
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03wqrwqi2pn95bxlg48jck6bg2y0zwil-goredo-2.11.0 \
  /nix/store/1dvailivgmy6xfqxqm05y3lyspbz2w38-goredo-2.11.0-info
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goredo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goredo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goredo
