From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steampipePackages.steampipe-plugin-aws: 1.33.0 -> 1.34.1
Date: Wed, 04 Nov 2026 08:44:32 +0000
Message-ID: <568269.c6626571837@nixpkgs.nixlore.dev>
In-Reply-To: <568269@nixpkgs.nixlore.dev>
References: <568269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568269#issuecomment-6626571837
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568269`
Commit: [`beb63cc7f14735500482c17cc433f5d7b90411f7`](https://github.com/NixOS/nixpkgs/commit/beb63cc7f14735500482c17cc433f5d7b90411f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/beb63cc7f14735500482c17cc433f5d7b90411f7..pull/568269/head))
Merge: [`8a620a69d879ddd639658d0aeb16dcdffbf26542`](https://github.com/NixOS/nixpkgs/commit/8a620a69d879ddd639658d0aeb16dcdffbf26542)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41798092536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6czj4bkgxy87aq8gg9y5v8a9f97i55is-steampipe-plugin-aws-1.34.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gq6wh5xb2j2pj2bccv0k8i1lsxx194il-steampipe-plugin-aws-1.34.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- steampipePackages.steampipe-plugin-aws
