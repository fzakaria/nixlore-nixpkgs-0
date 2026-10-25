From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-openapi: 0.9.0 -> 0.10.0
Date: Sun, 25 Oct 2026 01:52:46 +0000
Message-ID: <576165.c6392158808@nixpkgs.nixlore.dev>
In-Reply-To: <576165@nixpkgs.nixlore.dev>
References: <576165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576165#issuecomment-6392158808
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576165`
Commit: [`8ed0db962a0b529c031b73e07e3d7ee5d647c3cf`](https://github.com/NixOS/nixpkgs/commit/8ed0db962a0b529c031b73e07e3d7ee5d647c3cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ed0db962a0b529c031b73e07e3d7ee5d647c3cf..pull/576165/head))
Merge: [`35b7508711861aedea527ebe15035b0c26e795b2`](https://github.com/NixOS/nixpkgs/commit/35b7508711861aedea527ebe15035b0c26e795b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40151734691/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c4bg3sa4wpzghf5hg6s62jyds6g6i28-python3.14-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/0mwhzf405zfj3997v4q73vyljrjz8kiy-python3.13-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/x9q3asafsfm9kjpvj73xnxhxxx87i5jg-python3.13-sphinxcontrib-openapi-0.10.0 \
  /nix/store/7xlcqcwmbc7bgysds4y4xszjkkl58mii-python3.14-sphinxcontrib-openapi-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hq3bi8vli7i4vjmb5jii7jd38c1imm7a-python3.13-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/w95sfabccqda2civb12qyjb0fax0djl5-python3.14-sphinxcontrib-openapi-0.10.0 \
  /nix/store/ymkhzhflwzx70af7s93yxzffrksb98rc-python3.14-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/64f07s75wqkdm01g08w0ss32rb1gnf5s-python3.13-sphinxcontrib-openapi-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gif3760rlas97mfv29j4ig5957axd9sw-python3.13-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/624b5j1yxqsamx5b6dwj88xyqlbshc17-python3.13-sphinxcontrib-openapi-0.10.0 \
  /nix/store/wynvf82y2m85h9bbqz33wlj8xbsi85az-python3.14-sphinxcontrib-openapi-0.10.0-dist \
  /nix/store/ydz06b3yhvdg1qacsn6mpnw895kp1mmc-python3.14-sphinxcontrib-openapi-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sphinxcontrib-openapi
- python313Packages.sphinxcontrib-openapi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sphinxcontrib-openapi
- python313Packages.sphinxcontrib-openapi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sphinxcontrib-openapi
- python314Packages.sphinxcontrib-openapi
