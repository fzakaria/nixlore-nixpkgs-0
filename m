From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flake8-bugbear: 26.11.9 -> 26.11.22
Date: Tue, 24 Nov 2026 04:48:42 +0000
Message-ID: <592351.c7122359991@nixpkgs.nixlore.dev>
In-Reply-To: <592351@nixpkgs.nixlore.dev>
References: <592351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592351#issuecomment-7122359991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592351`
Commit: [`5a6e05fc23eb50f67c40580bc6b076c27ed75434`](https://github.com/NixOS/nixpkgs/commit/5a6e05fc23eb50f67c40580bc6b076c27ed75434) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a6e05fc23eb50f67c40580bc6b076c27ed75434..pull/592351/head))
Merge: [`29c143ca480cd251e5a3b28aecb72d46ac45088e`](https://github.com/NixOS/nixpkgs/commit/29c143ca480cd251e5a3b28aecb72d46ac45088e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45327436191/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0h6kdfj8px1n6rm90qvqs9gf45i2vsv-python3.14-flake8-bugbear-26.11.22 \
  /nix/store/s3wfldyip0cfzysnfmc1m9m07320lpc9-python3.13-flake8-bugbear-26.11.22 \
  /nix/store/3ji3dr9256kynz44lk2kwz8d6am7cz1y-python3.14-flake8-bugbear-26.11.22-dist \
  /nix/store/rwwzp4gg0iwb1hdrn50lvi8vh1ni4dna-python3.13-flake8-bugbear-26.11.22-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zaadv67krxg8bqcnb5vawsdrzm7r9l2y-python3.14-flake8-bugbear-26.11.22-dist \
  /nix/store/hi0qyl2kmm27mqbxcr130vc2mbfxk171-python3.13-flake8-bugbear-26.11.22 \
  /nix/store/93kpp2w15cx337n3yyzm55871icn9gvg-python3.14-flake8-bugbear-26.11.22 \
  /nix/store/z9hx5ag8awzm1sjp5xqn01dvaq868gjy-python3.13-flake8-bugbear-26.11.22-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fy1ff74q7mqjpvqi2kvf14gd1y1634c1-python3.13-flake8-bugbear-26.11.22 \
  /nix/store/q3269hn593c4rki1xal8djjh6qywkv1x-python3.14-flake8-bugbear-26.11.22 \
  /nix/store/lhlmnqjcl3c3rl4i7pp4ahbbqyr7df83-python3.14-flake8-bugbear-26.11.22-dist \
  /nix/store/553sbxqbm1ds77r6r6pyxb3g7azg421f-python3.13-flake8-bugbear-26.11.22-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.flake8-bugbear
- python313Packages.flake8-bugbear

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.flake8-bugbear
- python314Packages.flake8-bugbear

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flake8-bugbear
- python314Packages.flake8-bugbear
