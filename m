From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sklearn2pmml: 0.132.0 -> 0.133.1
Date: Tue, 03 Nov 2026 15:31:47 +0000
Message-ID: <554560.c6607947624@nixpkgs.nixlore.dev>
In-Reply-To: <554560@nixpkgs.nixlore.dev>
References: <554560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554560#issuecomment-6607947624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554560`
Commit: [`3bbbd26f4afd1cf2bdd2cfcd5f89140ced486b8c`](https://github.com/NixOS/nixpkgs/commit/3bbbd26f4afd1cf2bdd2cfcd5f89140ced486b8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bbbd26f4afd1cf2bdd2cfcd5f89140ced486b8c..pull/554560/head))
Merge: [`ae046a7688569c5e90e916895282aba0051fe017`](https://github.com/NixOS/nixpkgs/commit/ae046a7688569c5e90e916895282aba0051fe017)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41651589381/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61fxzhzhhi9riqq992zibv7jzb91cbx8-python3.14-sklearn2pmml-0.133.1-dist \
  /nix/store/8m1s6009qcl27bdf0pms4vpfcdyfd095-python3.14-sklearn2pmml-0.133.1 \
  /nix/store/370b8biq3n9v10g95s3sq2q6qdy4992s-python3.13-sklearn2pmml-0.133.1 \
  /nix/store/3m57cjywjb53l4csjmvj7p0fg4zhjwys-python3.13-sklearn2pmml-0.133.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4qrg3sqd9pznf2q4v6jyjhfgj9zjvzf5-python3.14-sklearn2pmml-0.133.1 \
  /nix/store/rx9xy0armg80gjcj2i3f04a4qlcdg9j1-python3.14-sklearn2pmml-0.133.1-dist \
  /nix/store/4zxrm67qy8v3jkhg716xv2sfk25p50rd-python3.13-sklearn2pmml-0.133.1-dist \
  /nix/store/alqsbinz7ijkfhkjcn4xg4s2dxbmv7jf-python3.13-sklearn2pmml-0.133.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6rv8dffbr1m5nfpgvwm5vy617imi0x75-python3.13-sklearn2pmml-0.133.1-dist \
  /nix/store/ny4pg9ma00f1klm9j8njwwn3ybfg13fj-python3.14-sklearn2pmml-0.133.1 \
  /nix/store/lc30xjrkjfakvyk516wqv02wna76avix-python3.14-sklearn2pmml-0.133.1-dist \
  /nix/store/d9fsdrkibfwswaa8zxkr62iv0cm00xl1-python3.13-sklearn2pmml-0.133.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.sklearn2pmml
- python313Packages.sklearn2pmml

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.sklearn2pmml
- python314Packages.sklearn2pmml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.sklearn2pmml
- python314Packages.sklearn2pmml
