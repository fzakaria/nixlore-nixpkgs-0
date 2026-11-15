From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystrich: 0.20 -> 0.21
Date: Sun, 15 Nov 2026 00:31:35 +0000
Message-ID: <587896.c6886631190@nixpkgs.nixlore.dev>
In-Reply-To: <587896@nixpkgs.nixlore.dev>
References: <587896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587896#issuecomment-6886631190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587896`
Commit: [`7ee61dab22df8468b322bcf64220e52babe046d4`](https://github.com/NixOS/nixpkgs/commit/7ee61dab22df8468b322bcf64220e52babe046d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ee61dab22df8468b322bcf64220e52babe046d4..pull/587896/head))
Merge: [`07c22dafe4d5610661daf6000cbe6c2bd7f6558a`](https://github.com/NixOS/nixpkgs/commit/07c22dafe4d5610661daf6000cbe6c2bd7f6558a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43658050130/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xi5ai5si4jnypm2qwsfik0v0spqgj759-python3.14-pystrich-0.21-dist \
  /nix/store/8cgzrx8xq19zmzmpp8wpmzs2rx3c50mr-python3.13-pystrich-0.21-dist \
  /nix/store/j8si2wcc7k7spdjn9pzp5c894f426av3-python3.14-pystrich-0.21 \
  /nix/store/yw8l39594rpwjv3hsj3h1bry2icxnygi-python3.13-pystrich-0.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7la0lrip2bvv5phgn44f9fripsanx4cw-python3.13-pystrich-0.21 \
  /nix/store/34jkzmbwpdxgj7fnjzwq14x3pxm7xm15-python3.14-pystrich-0.21-dist \
  /nix/store/95ljh31ac3nmbgpn67zg1dxa38y72fnz-python3.14-pystrich-0.21 \
  /nix/store/5mnh97fmfc8hlzph9d3v4d2n3nmnzyiq-python3.13-pystrich-0.21-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2yv0258zn9414x2fjhwinl66s33hwiag-python3.13-pystrich-0.21 \
  /nix/store/m3f9fyac6k25x690qqmj53jpiqkl5b85-python3.14-pystrich-0.21-dist \
  /nix/store/5hq5f1076pvjmj29m5yin21g9z6zp8z4-python3.13-pystrich-0.21-dist \
  /nix/store/i3qrdalljzl8x5w7hlzl3gax1lf5a39k-python3.14-pystrich-0.21
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pystrich
- python313Packages.pystrich

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pystrich
- python313Packages.pystrich

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pystrich
- python314Packages.pystrich
