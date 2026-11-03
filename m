From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: 6.15.14+250924 -> 7.7.0+261020
Date: Tue, 03 Nov 2026 12:13:24 +0000
Message-ID: <579315.c6603489420@nixpkgs.nixlore.dev>
In-Reply-To: <579315@nixpkgs.nixlore.dev>
References: <579315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579315#issuecomment-6603489420
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579315`
Commit: [`b7d9fcdf96be95dd9c7dc45eba1d6beb24b49f05`](https://github.com/NixOS/nixpkgs/commit/b7d9fcdf96be95dd9c7dc45eba1d6beb24b49f05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7d9fcdf96be95dd9c7dc45eba1d6beb24b49f05..pull/579315/head))
Merge: [`eca8ea751c3ef41467a3997ea40d5a27adb19609`](https://github.com/NixOS/nixpkgs/commit/eca8ea751c3ef41467a3997ea40d5a27adb19609)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41632754016/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3caghpdj3819zy0nmszh5bg74l5q8bkj-limesurvey-7.7.0+261020
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3yh52n4i7a1bw5fbrp0z95hr92flf2v-limesurvey-7.7.0+261020
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjjkfffvrgg9k4hlxlsbwjpnr56xkfhh-limesurvey-7.7.0+261020
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- limesurvey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- limesurvey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- limesurvey
