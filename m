From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hotspring: 3.1.0 -> 5.0.1
Date: Tue, 03 Nov 2026 11:23:35 +0000
Message-ID: <581181.c6602525067@nixpkgs.nixlore.dev>
In-Reply-To: <581181@nixpkgs.nixlore.dev>
References: <581181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581181#issuecomment-6602525067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581181`
Commit: [`f1436617d011d030317fcdc72d653d20af1484cf`](https://github.com/NixOS/nixpkgs/commit/f1436617d011d030317fcdc72d653d20af1484cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1436617d011d030317fcdc72d653d20af1484cf..pull/581181/head))
Merge: [`34cdf7f34ece064d81cea356eb4d7c058e58bb4c`](https://github.com/NixOS/nixpkgs/commit/34cdf7f34ece064d81cea356eb4d7c058e58bb4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41622088139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c4w5w1gcv11y8slj20kj7rva84ind73-python3.14-python-hotspring-4.0.0-dist \
  /nix/store/6lbxhyzn832mfdw98i286ckk68dfvwxw-python3.14-python-hotspring-4.0.0 \
  /nix/store/xd6s3yi38v1lzyhdhd14r90618xxz4av-python3.13-python-hotspring-4.0.0 \
  /nix/store/djx7pf7jvlfk194y640n3q9a47j60l0n-python3.13-python-hotspring-4.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfvkm1i0vg4fq5albv13lprpxzqdabgg-python3.13-python-hotspring-4.0.0-dist \
  /nix/store/ckrn3shsrgyav58i1m7vs6ixk4yp3x4l-python3.14-python-hotspring-4.0.0-dist \
  /nix/store/kcir1rdhk58ch7r4ifs236nzhib88vj4-python3.14-python-hotspring-4.0.0 \
  /nix/store/w53lazhw3xir5zm7s5fgaf74bcrpajmj-python3.13-python-hotspring-4.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.hotspring

  :white_check_mark: 2 packages built:

- python313Packages.python-hotspring
- python314Packages.python-hotspring

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.hotspring

  :white_check_mark: 2 packages built:

- python314Packages.python-hotspring
- python313Packages.python-hotspring

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.python-hotspring
- python314Packages.python-hotspring
