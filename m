From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: 2.9.9 -> 3.0.1
Date: Mon, 16 Nov 2026 23:33:38 +0000
Message-ID: <588789.c6932641296@nixpkgs.nixlore.dev>
In-Reply-To: <588789@nixpkgs.nixlore.dev>
References: <588789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588789#issuecomment-6932641296
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588789`
Commit: [`c648cf642672689bce0382a0c7bf1b010bd74c07`](https://github.com/NixOS/nixpkgs/commit/c648cf642672689bce0382a0c7bf1b010bd74c07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c648cf642672689bce0382a0c7bf1b010bd74c07..pull/588789/head))
Merge: [`449162bc90acf6791808650a344804de2cb91a30`](https://github.com/NixOS/nixpkgs/commit/449162bc90acf6791808650a344804de2cb91a30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43978775215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8vqh2skrnx1fvk60ld6n22vl1dsq26r-pyxel-3.0.1 \
  /nix/store/7czjqx7gbizdwn4crwlc5zv07k9wd0kr-pyxel-3.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cv0bk9kjnq272x5s53dk5nkwzvdr2n79-pyxel-3.0.1-dist \
  /nix/store/717xdfilmzvqkk0js0wy893if9hjdwyc-pyxel-3.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9nxcvh180g32vby3pkx7lywjcsnv87i-pyxel-3.0.1-dist \
  /nix/store/1c5xla898dh67hxsi2xpaxdvgbrvl1js-pyxel-3.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pyxel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pyxel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pyxel
