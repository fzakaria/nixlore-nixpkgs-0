From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gb-backup: 0-unstable-2026-08-17 -> 0-unstable-2026-11-10
Date: Wed, 11 Nov 2026 10:32:43 +0000
Message-ID: <586605.c6793481868@nixpkgs.nixlore.dev>
In-Reply-To: <586605@nixpkgs.nixlore.dev>
References: <586605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586605#issuecomment-6793481868
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586605`
Commit: [`d0e832b9b05656fedcfc26cf2f67a38959b8f051`](https://github.com/NixOS/nixpkgs/commit/d0e832b9b05656fedcfc26cf2f67a38959b8f051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0e832b9b05656fedcfc26cf2f67a38959b8f051..pull/586605/head))
Merge: [`b58e5141455634127114e4a2b2039fb92a3d2fcd`](https://github.com/NixOS/nixpkgs/commit/b58e5141455634127114e4a2b2039fb92a3d2fcd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002997917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/657ibcfxl9z2dg0pzzlkd1ld9jdpwqkc-gb-backup-0-unstable-2026-11-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rwf0answw0c3iadnbw0kcyfp9sh7zlk-gb-backup-0-unstable-2026-11-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnhda8l51672hzld3d75hq1wxz07mypg-gb-backup-0-unstable-2026-11-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gb-backup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gb-backup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gb-backup
