From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stac-validator: 4.6.1 -> 4.6.3
Date: Thu, 26 Nov 2026 02:47:13 +0000
Message-ID: <593064.c7181117939@nixpkgs.nixlore.dev>
In-Reply-To: <593064@nixpkgs.nixlore.dev>
References: <593064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593064#issuecomment-7181117939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593064`
Commit: [`61a0012b428e534fa0f7ec4035dffb68579bc615`](https://github.com/NixOS/nixpkgs/commit/61a0012b428e534fa0f7ec4035dffb68579bc615) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61a0012b428e534fa0f7ec4035dffb68579bc615..pull/593064/head))
Merge: [`490bf17908c1c644ec5c1e9cf835a3ec2d5432d0`](https://github.com/NixOS/nixpkgs/commit/490bf17908c1c644ec5c1e9cf835a3ec2d5432d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45743281358/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7qzhgibh54sy024m6mqa4y798sv55nq-python3.14-stac-validator-4.6.3-dist \
  /nix/store/sz66shhrl3ddc1xdj7f1m5pidy038c6k-python3.14-stac-validator-4.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pfdc34zajsn5lngpq40dkb758pnf8mx5-python3.14-stac-validator-4.6.3-dist \
  /nix/store/rf9a2vf0kz4fr5rl6fix0s3ngl0z8mb4-python3.14-stac-validator-4.6.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ifi7xk803jdzzvpfya84fpdghikhscv-python3.14-stac-validator-4.6.3-dist \
  /nix/store/6h3gfmx0qr6xc5ysgy7mvqlm1h1myhd9-python3.14-stac-validator-4.6.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator
