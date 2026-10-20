From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: 0-unstable-2026-09-01 -> 0-unstable-2026-10-08
Date: Tue, 20 Oct 2026 11:23:43 +0000
Message-ID: <573769.c6289747106@nixpkgs.nixlore.dev>
In-Reply-To: <573769@nixpkgs.nixlore.dev>
References: <573769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573769#issuecomment-6289747106
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573769`
Commit: [`b268385f6a0cc66b63a390b92dc80dbee23bc89a`](https://github.com/NixOS/nixpkgs/commit/b268385f6a0cc66b63a390b92dc80dbee23bc89a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b268385f6a0cc66b63a390b92dc80dbee23bc89a..pull/573769/head))
Merge: [`3750ae69dc464a541f55332e9e3882cde43377b9`](https://github.com/NixOS/nixpkgs/commit/3750ae69dc464a541f55332e9e3882cde43377b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39412947132/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lv6n9igz42dxflk7iwmb04p7fija4rsy-seconlay-0-unstable-2026-10-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hyd8a0rwc1z2ylgmi2w238ylgljxydf-seconlay-0-unstable-2026-10-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seconlay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seconlay

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
