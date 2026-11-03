From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: 1.9.0 -> 1.10.0
Date: Tue, 03 Nov 2026 10:10:19 +0000
Message-ID: <581439.c6600820652@nixpkgs.nixlore.dev>
In-Reply-To: <581439@nixpkgs.nixlore.dev>
References: <581439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581439#issuecomment-6600820652
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581439`
Commit: [`b148f651fe58fa8a3147508b62c0d9bb30ceebb5`](https://github.com/NixOS/nixpkgs/commit/b148f651fe58fa8a3147508b62c0d9bb30ceebb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b148f651fe58fa8a3147508b62c0d9bb30ceebb5..pull/581439/head))
Merge: [`1360db2a78391eeeec571cd2e7ac0507952484f5`](https://github.com/NixOS/nixpkgs/commit/1360db2a78391eeeec571cd2e7ac0507952484f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41613165220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97dira2mkkc8hd528vsfzi6k0g2gka2y-eilmeldung-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymyal5kdcgb4lpbjm00cvjhi4snp9lid-eilmeldung-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/524634m4i78lwddll19s50f0n0nzjap6-eilmeldung-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eilmeldung

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eilmeldung

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eilmeldung
