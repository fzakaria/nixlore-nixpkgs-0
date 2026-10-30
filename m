From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grav_2: 2.2.6 -> 2.2.11
Date: Fri, 30 Oct 2026 14:03:55 +0000
Message-ID: <577665.c6524710554@nixpkgs.nixlore.dev>
In-Reply-To: <577665@nixpkgs.nixlore.dev>
References: <577665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577665#issuecomment-6524710554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577665`
Commit: [`7899395cae13c83790406d371e563a8677db70ab`](https://github.com/NixOS/nixpkgs/commit/7899395cae13c83790406d371e563a8677db70ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7899395cae13c83790406d371e563a8677db70ab..pull/577665/head))
Merge: [`a9c269a8bfbd7248ef1007212a74883cebf218b6`](https://github.com/NixOS/nixpkgs/commit/a9c269a8bfbd7248ef1007212a74883cebf218b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41067821958/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh8gyvfpjhzmc6abc7pfpmxb4wfp1an7-grav-2.2.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li6hshyv622v2ln7fdg22x9xvx9jbchw-grav-2.2.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9bfjdglqnys4s705wi5f5zbjgkq73pz2-grav-2.2.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grav_2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grav_2
