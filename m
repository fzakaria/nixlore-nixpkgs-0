From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.mongodb: 2.5.5 -> 2.5.7
Date: Sat, 14 Nov 2026 23:44:27 +0000
Message-ID: <588251.c6886075612@nixpkgs.nixlore.dev>
In-Reply-To: <588251@nixpkgs.nixlore.dev>
References: <588251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588251#issuecomment-6886075612
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588251`
Commit: [`c1f69778b5d284d04224dad991f7b1c7d8854b5a`](https://github.com/NixOS/nixpkgs/commit/c1f69778b5d284d04224dad991f7b1c7d8854b5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1f69778b5d284d04224dad991f7b1c7d8854b5a..pull/588251/head))
Merge: [`997c6c38c0aa03c789b5fee5741f225458221942`](https://github.com/NixOS/nixpkgs/commit/997c6c38c0aa03c789b5fee5741f225458221942)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43653316217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hi8x1f9lffhna7zsqdvmxxp4vnsji9ij-php-mongodb-2.5.7 \
  /nix/store/6x69xi20bjz9r7prd0sfvlfp7cvsjp6n-php-mongodb-2.5.7 \
  /nix/store/x0jk8znhbjdfz64c463bbaqjwp2q6hbb-php-mongodb-2.5.7 \
  /nix/store/4xz9fdd3qwf9c7as333ppliqdmbnghvd-php-mongodb-2.5.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3i723lb9857x4g20g8d8mll79c4nrdxm-php-mongodb-2.5.7 \
  /nix/store/mwf18dwmgi5zqzr6qj6vmkj9ijnw9qjd-php-mongodb-2.5.7 \
  /nix/store/ccz7rljwp12jqlzwk23xpafd96q2aban-php-mongodb-2.5.7 \
  /nix/store/k4qqr6pj262ylzp8a1l73adm2pwsk3h0-php-mongodb-2.5.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hjz4qvw66ghvjsavr5hy930wg9lw3vrl-php-mongodb-2.5.7 \
  /nix/store/b03iwglskpygfh794h62r3an6a0qx568-php-mongodb-2.5.7 \
  /nix/store/09fyi5xj9rvy0w9rm9vrcgni79gjsv71-php-mongodb-2.5.7 \
  /nix/store/5fdpb36jzf6mfsq2f8yml65iw10y2ra2-php-mongodb-2.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php84Extensions.mongodb
- php86Extensions.mongodb
- php83Extensions.mongodb
- phpExtensions.mongodb (php85Extensions.mongodb)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php84Extensions.mongodb
- php86Extensions.mongodb
- php83Extensions.mongodb
- phpExtensions.mongodb (php85Extensions.mongodb)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- php83Extensions.mongodb
- php84Extensions.mongodb
- phpExtensions.mongodb (php85Extensions.mongodb)
- php86Extensions.mongodb
