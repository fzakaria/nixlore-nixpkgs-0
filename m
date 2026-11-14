From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.cardimpose: 0.2.2 -> 0.3.0
Date: Sat, 14 Nov 2026 07:56:37 +0000
Message-ID: <587931.c6874172755@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931#issuecomment-6874172755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587931`
Commit: [`1082cb0094171e93a68ebfaccd3ef844f4c5fe96`](https://github.com/NixOS/nixpkgs/commit/1082cb0094171e93a68ebfaccd3ef844f4c5fe96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1082cb0094171e93a68ebfaccd3ef844f4c5fe96..pull/587931/head))
Merge: [`d0ee3c10e6c388ee343115aa27b2a8254fe80b62`](https://github.com/NixOS/nixpkgs/commit/d0ee3c10e6c388ee343115aa27b2a8254fe80b62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571889849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvb07n630hsirlh4q1s0hyb9glmvi4gs-python3.13-cardimpose-0.3.0 \
  /nix/store/xb8ljvqk212hyxkxnp2x8jj8r99vvxkb-python3.14-cardimpose-0.3.0-dist \
  /nix/store/4cvxhsr9w3cpzzi8qmnk6mc8z9gbg11q-python3.14-cardimpose-0.3.0 \
  /nix/store/6b38idqwr81yvrqxfmlldyav7gm0n17z-python3.14-cardimpose-0.3.0-dist \
  /nix/store/0r7hay3xjx10wm0byld8csw369rflnym-python3.14-cardimpose-0.3.0 \
  /nix/store/b7w61k046i2zajwfx2ar94b38f1gh887-python3.13-cardimpose-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8llblpy8ira1jbdkl1aaqdzm7rss2qp-python3.14-cardimpose-0.3.0-dist \
  /nix/store/88dx36jlp7wgwfrgvapwbpxxipkxapcb-python3.13-cardimpose-0.3.0 \
  /nix/store/vgh9k3bim1d517kag60f5h47bxh99nv2-python3.14-cardimpose-0.3.0 \
  /nix/store/5dax3yklc9vh1mgvcmkaj8wp2771iav3-python3.13-cardimpose-0.3.0-dist \
  /nix/store/1ads9w2j1zdjmx8aqww75kxyrpgq1x5h-python3.14-cardimpose-0.3.0-dist \
  /nix/store/q0msqnqyn0fcp8gai3q8vx92nv08npzz-python3.14-cardimpose-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnwpr2czh33zfqx50q457fdwm1v45784-python3.14-cardimpose-0.3.0-dist \
  /nix/store/zza5il955f3nsw6jqfvxgv2259kwf39m-python3.13-cardimpose-0.3.0 \
  /nix/store/1vli5ihr9y2ahk937xc033ynkyy1nnr9-python3.13-cardimpose-0.3.0-dist \
  /nix/store/siys3naycgrj9q5jjpmbh2rl6k90jp4j-python3.14-cardimpose-0.3.0 \
  /nix/store/c2h4hvp522rrnwyii8iysiklwdza12kh-python3.14-cardimpose-0.3.0-dist \
  /nix/store/gki5mkbdqh8vrii9vmf5bwnfvqfrms06-python3.14-cardimpose-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.cardimpose
- cardimpose
- python313Packages.cardimpose

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.cardimpose
- python313Packages.cardimpose
- cardimpose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cardimpose
- python313Packages.cardimpose
- python314Packages.cardimpose
