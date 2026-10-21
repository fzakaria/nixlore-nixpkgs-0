From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steampipePackages.steampipe-plugin-aws: 1.33.0 -> 1.34.1
Date: Wed, 21 Oct 2026 20:03:52 +0000
Message-ID: <568269.c6325357044@nixpkgs.nixlore.dev>
In-Reply-To: <568269@nixpkgs.nixlore.dev>
References: <568269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568269#issuecomment-6325357044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568269`
Commit: [`099d3062870065d1f304cde3683dcb478521ba50`](https://github.com/NixOS/nixpkgs/commit/099d3062870065d1f304cde3683dcb478521ba50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/099d3062870065d1f304cde3683dcb478521ba50..pull/568269/head))
Merge: [`73e11a4ce61d2728efa2a266aa7bac1437f813bd`](https://github.com/NixOS/nixpkgs/commit/73e11a4ce61d2728efa2a266aa7bac1437f813bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39663872418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ymad9257nj5rs5vl2bkbwyd3a50hs1m-steampipe-plugin-aws-1.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9n8yamjz2f60vasr6akfbq4l6xlfr1qa-steampipe-plugin-aws-1.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs1sv0vgj9s2s71afbavqsyfhn5vgxgi-steampipe-plugin-aws-1.34.0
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

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws
