From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aerosmart-modbus: 0.3.5 -> 0.3.8
Date: Sat, 28 Nov 2026 02:45:56 +0000
Message-ID: <594393.c7232579507@nixpkgs.nixlore.dev>
In-Reply-To: <594393@nixpkgs.nixlore.dev>
References: <594393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594393#issuecomment-7232579507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594393`
Commit: [`06b7c40b10f56f5dbf0411bbda21091618df61cf`](https://github.com/NixOS/nixpkgs/commit/06b7c40b10f56f5dbf0411bbda21091618df61cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06b7c40b10f56f5dbf0411bbda21091618df61cf..pull/594393/head))
Merge: [`40429b452989e23a8459005c2468450165643a7e`](https://github.com/NixOS/nixpkgs/commit/40429b452989e23a8459005c2468450165643a7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099448353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bzicph2866g9zjwkxfqanhs1qzq9n5lq-python3.13-aerosmart-modbus-0.3.8 \
  /nix/store/m88fzdk5jkn9ps2srkgamkyg8hzy0c1l-python3.14-aerosmart-modbus-0.3.8 \
  /nix/store/phddjn0qmsgg380pmjbmsk2dj1divyxz-python3.13-aerosmart-modbus-0.3.8-dist \
  /nix/store/gyap28m1zz1dwa8iw5pfqjfr9cdmgzhx-python3.14-aerosmart-modbus-0.3.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvg9g5m3bmq65s5yr9h93ysg1nzp98il-python3.14-aerosmart-modbus-0.3.8-dist \
  /nix/store/zs5pi10wkcy31cxv1d9lma7wzpq7xm91-python3.13-aerosmart-modbus-0.3.8 \
  /nix/store/y936f8jk61qfyn4czwi1ski9xq1i97k9-python3.14-aerosmart-modbus-0.3.8 \
  /nix/store/vmp3gnhqn3p7zv2dcp74hvsw4lqlm0ck-python3.13-aerosmart-modbus-0.3.8-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.aerosmart

  :white_check_mark: 2 packages built:

- python313Packages.aerosmart-modbus
- python314Packages.aerosmart-modbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.aerosmart

  :white_check_mark: 2 packages built:

- python313Packages.aerosmart-modbus
- python314Packages.aerosmart-modbus
