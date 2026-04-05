From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ly: 0.9.9 -> 0.9.10
Date: Sun, 05 Apr 2026 07:26:25 +0000
Message-ID: <505871.c4188454217@nixpkgs.nixlore.dev>
In-Reply-To: <505871@nixpkgs.nixlore.dev>
References: <505871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505871#issuecomment-4188454217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505871`
Commit: [`38a1a58bc55935891794778eabdd1ed0b59a8c0c`](https://github.com/NixOS/nixpkgs/commit/38a1a58bc55935891794778eabdd1ed0b59a8c0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38a1a58bc55935891794778eabdd1ed0b59a8c0c..pull/505871/head))
Merge: [`40620751c003679b2f489d359b3c46283ae82829`](https://github.com/NixOS/nixpkgs/commit/40620751c003679b2f489d359b3c46283ae82829)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23996717119

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505871-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2x2pwvmkqbbxkb6fx72dvsmdbiwznq29-frescobaldi-4.0.4 \
  /nix/store/0qgamv9xwwzq4zmkc9xn1r6bk634aq5p-frescobaldi-4.0.4-dist \
  /nix/store/jzzbb1qj5jcrs4inpgznv6rgbgmn1pdz-python3.13-python-ly-0.9.10 \
  /nix/store/k7w0lxy17aps2lvdh3x2zllgbvizmlwf-python3.13-python-ly-0.9.10-dist \
  /nix/store/wqliwfighkk6k7i1r12qy1h2nkryh2f3-python3.14-python-ly-0.9.10 \
  /nix/store/j82ch2mk3frzs16kb5cmnr98m6xynv7v-python3.14-python-ly-0.9.10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505871-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47k2jyhklpaxmmh2wgligl2b5wg89w75-frescobaldi-4.0.4 \
  /nix/store/v3yvsvgwxnclhb0grnf96jvbcl7rr8f0-frescobaldi-4.0.4-dist \
  /nix/store/rqdfdpcp227wv6f6bl7xw6kyzmxk6jbl-python3.13-python-ly-0.9.10 \
  /nix/store/canb6b69brcddqmvb789zxs0r2sm5i8g-python3.13-python-ly-0.9.10-dist \
  /nix/store/jn9g5r3gm9ay4715y2iv8grmss3df06p-python3.14-python-ly-0.9.10 \
  /nix/store/lcc16j6wpj2cmckcy3nz3qacjpfh0wn8-python3.14-python-ly-0.9.10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505871-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp2v1n7qcbygg5x1wvkllpx89qhbh8z5-python3.13-python-ly-0.9.10 \
  /nix/store/68qf7519b4dp728ifj56d0y2b28fy2fa-python3.13-python-ly-0.9.10-dist \
  /nix/store/jfmhq5gh91x6idjcshlva5590cwsl0vy-python3.14-python-ly-0.9.10 \
  /nix/store/clmbdyrqy68hj1b6hz66b0bk75w3pbbx-python3.14-python-ly-0.9.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505871-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0rrkzpyvyqfvjr0kd2v23b4yvzv1yrw-python3.13-python-ly-0.9.10 \
  /nix/store/rmpzda84qvli0lng4k368n0q2l793b0y-python3.13-python-ly-0.9.10-dist \
  /nix/store/l6j55ymh08c70jh8lmj3f9wnvch7z6mm-python3.14-python-ly-0.9.10 \
  /nix/store/cg08f7x1yf8dksfvlrq3i2cm8lb7lx6k-python3.14-python-ly-0.9.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- frescobaldi
- frescobaldi.dist
- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- frescobaldi
- frescobaldi.dist
- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist
