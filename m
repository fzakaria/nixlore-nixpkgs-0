From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laravel: 5.32.0 -> 5.33.0
Date: Wed, 18 Nov 2026 23:06:09 +0000
Message-ID: <589428.c6994261608@nixpkgs.nixlore.dev>
In-Reply-To: <589428@nixpkgs.nixlore.dev>
References: <589428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589428#issuecomment-6994261608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589428`
Commit: [`fbcba4194712c49ab399488161e0f83aad2d64f3`](https://github.com/NixOS/nixpkgs/commit/fbcba4194712c49ab399488161e0f83aad2d64f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbcba4194712c49ab399488161e0f83aad2d64f3..pull/589428/head))
Merge: [`dbdae55c7c79e4bc84d5aa374042e720ee561843`](https://github.com/NixOS/nixpkgs/commit/dbdae55c7c79e4bc84d5aa374042e720ee561843)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44406439626/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvdg54gxxbwkww22vjy0ribv5fv7v9kd-laravel-5.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w68skpm7g46xs8m200m53bzbhhcm316-laravel-5.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahssz78lj7s2gnjx2jxg0awlwcrh20iw-laravel-5.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- laravel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- laravel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- laravel
