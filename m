From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycm-cmake-modules: 0.18.6 -> 0.18.7
Date: Mon, 16 Nov 2026 21:27:43 +0000
Message-ID: <588982.c6929908205@nixpkgs.nixlore.dev>
In-Reply-To: <588982@nixpkgs.nixlore.dev>
References: <588982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588982#issuecomment-6929908205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588982`
Commit: [`4b45e12f90099f77f0318f16750558cd121924bf`](https://github.com/NixOS/nixpkgs/commit/4b45e12f90099f77f0318f16750558cd121924bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b45e12f90099f77f0318f16750558cd121924bf..pull/588982/head))
Merge: [`7545aca0f89a5f082028b7a53cea956259290ee6`](https://github.com/NixOS/nixpkgs/commit/7545aca0f89a5f082028b7a53cea956259290ee6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43958372239/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zdynxwyfglxkfv80l2qy201zx1xq6jx9-yarp-4.0.0 \
  /nix/store/m04wxvj2pw0gifvgykpyldb14ph1vgnk-ycm-cmake-modules-0.18.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91vj8b64dqdkib3jxzzff48dvz00c2x1-yarp-4.0.0 \
  /nix/store/y97k6jqqn3m4kk6rx0lvpi7sknhj6107-ycm-cmake-modules-0.18.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ycm-cmake-modules
- yarp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ycm-cmake-modules
- yarp
