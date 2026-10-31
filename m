From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.distorm3: 3.5.2 -> 3.5.2b
Date: Sat, 31 Oct 2026 12:22:56 +0000
Message-ID: <495074.c6543308041@nixpkgs.nixlore.dev>
In-Reply-To: <495074@nixpkgs.nixlore.dev>
References: <495074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495074#issuecomment-6543308041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 495074 --eval local`
Commit: [`a915876305c4c80cd089158c5ac0dcabdf198403`](https://github.com/NixOS/nixpkgs/commit/a915876305c4c80cd089158c5ac0dcabdf198403) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a915876305c4c80cd089158c5ac0dcabdf198403..pull/495074/head))
Merge: [`de25891f358f8f0e530fdef13c21b7a9a790fb1c`](https://github.com/NixOS/nixpkgs/commit/de25891f358f8f0e530fdef13c21b7a9a790fb1c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41196295764/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gg7i03sbqdaazsfnjw0j15vwk8cy56hq-steamvr-linux-fixes-0.1.4
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.distorm3
- python314Packages.distorm3

  :white_check_mark: 1 package built:

- steamvr-linux-fixes

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.distorm3
- python314Packages.distorm3

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.distorm3
- python314Packages.distorm3
