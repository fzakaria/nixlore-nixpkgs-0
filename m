From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjs: 140.2 -> 140.3
Date: Wed, 18 Nov 2026 19:05:02 +0000
Message-ID: <589268.c6988631233@nixpkgs.nixlore.dev>
In-Reply-To: <589268@nixpkgs.nixlore.dev>
References: <589268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589268#issuecomment-6988631233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589268`
Commit: [`5eabd9bab963463817e9ea99025e17848079d9cf`](https://github.com/NixOS/nixpkgs/commit/5eabd9bab963463817e9ea99025e17848079d9cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eabd9bab963463817e9ea99025e17848079d9cf..pull/589268/head))
Merge: [`6c9186c00a49c8da209d29cf9e037d01eb1336a5`](https://github.com/NixOS/nixpkgs/commit/6c9186c00a49c8da209d29cf9e037d01eb1336a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44373354256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6g84xvkcqyl2razn3q6pnqw105bfc36j-cinnamon-screensaver-6.6.1 \
  /nix/store/9c95qlv7xnw36s488cvyy5fcj58v97wp-cjs-140.3-dev \
  /nix/store/xnjkzz17z0d9bgszf2qh3arvnijwk6l2-cjs-140.3 \
  /nix/store/44amiw0jw33y6zahzm6h3889fmffm8v6-cinnamon-6.6.9 \
  /nix/store/fz8f3bd7a5jfswc2p21ppq1frhqxblxv-themechanger-0.12.1 \
  /nix/store/qc1x5p3rl7xznpr5j9z7giwhhx7mg0pg-cinnamon-gsettings-overrides \
  /nix/store/0s47ndk9hj40scay30s34kaljifk1wwd-nemo-preview-6.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bvfv30sbpsnzmhqi908sgqmbn2whfg0i-cinnamon-screensaver-6.6.1 \
  /nix/store/8x6f9b5146k10ajj9sv5ps1n4pll0jjq-cjs-140.3 \
  /nix/store/0gpm4snlbwx372ds3v4i4qisb9gi267i-cjs-140.3-dev \
  /nix/store/scgmbawnii3f2j4nnhnd7jzrvsh6cr0g-cinnamon-6.6.9 \
  /nix/store/sxadwb9x5l41v9sbdd2zfis6iii2db29-nemo-preview-6.6.0 \
  /nix/store/x14s6vbyhq6agccbi3vxfjsqxlrfnw2i-themechanger-0.12.1 \
  /nix/store/ik19izz7msz1sm7k77id2nj3cmwk005j-cinnamon-gsettings-overrides
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cinnamon
- cjs
- nemo-preview
- cinnamon-gsettings-overrides
- themechanger
- cinnamon-screensaver

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- cinnamon
- cjs
- nemo-preview
- cinnamon-gsettings-overrides
- themechanger
- cinnamon-screensaver
