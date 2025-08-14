From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.noisereduce: init at 3.0.3
Date: Thu, 14 Aug 2025 07:00:58 +0000
Message-ID: <433574.c3187196237@nixpkgs.nixlore.dev>
In-Reply-To: <433574@nixpkgs.nixlore.dev>
References: <433574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433574#issuecomment-3187196237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433574`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16958101656

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlz0lsrcj8fbbs9ch39f3d5xbcji6bmi-python3.12-noisereduce-3.0.3 \
  /nix/store/b3dpx9fiz2wwaq606n2lbc42k6ckafml-python3.12-noisereduce-3.0.3-dist \
  /nix/store/48d9aqq8h8bbslc5wk2rbvq6rj6gaygi-python3.13-noisereduce-3.0.3 \
  /nix/store/y1qlwp5cz3avp68h86lnxdpnn8szqda4-python3.13-noisereduce-3.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25q95wzzczj89pgx5fwaqy7qhha3ac7s-python3.12-noisereduce-3.0.3 \
  /nix/store/1cf5878rjwslfi9dhlqmf9xzppnbkgnp-python3.12-noisereduce-3.0.3-dist \
  /nix/store/0j5qjpiwh2dya4hxbzhpaws2qpmz0ggy-python3.13-noisereduce-3.0.3 \
  /nix/store/bqlrr3hv7xkfvxgkwz2cdi2d3ars5m8s-python3.13-noisereduce-3.0.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfm83bmgnfzfczq4iiani85hcdjqv0kg-python3.12-noisereduce-3.0.3 \
  /nix/store/0fxll98w5nx5p465lcfsnq4lqfhfal8r-python3.12-noisereduce-3.0.3-dist \
  /nix/store/a78w2wfv25ymhkl5pc99rlmbja8cgv9k-python3.13-noisereduce-3.0.3 \
  /nix/store/ism1k2cb0nfblsdxd52cy0xazvvkww91-python3.13-noisereduce-3.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4vqgfckkg7wyhfss3pg71jl0kc21ldl-python3.12-noisereduce-3.0.3 \
  /nix/store/g43zq22aymi8nmh4bnkhx9ydiy0ykgzf-python3.12-noisereduce-3.0.3-dist \
  /nix/store/45qzbskcwb4pjr61xn0ndy1asl3mjwyl-python3.13-noisereduce-3.0.3 \
  /nix/store/3qqd3lzlw3v2l67ml5b5gaxhch5gklh2-python3.13-noisereduce-3.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.noisereduce
- python312Packages.noisereduce.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.noisereduce
- python312Packages.noisereduce.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.noisereduce
- python312Packages.noisereduce.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.noisereduce
- python312Packages.noisereduce.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist
