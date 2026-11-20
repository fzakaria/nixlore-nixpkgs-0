From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.developer-disk-image: 0.3.0 -> 0.3.1
Date: Fri, 20 Nov 2026 21:40:37 +0000
Message-ID: <590696.c7051278464@nixpkgs.nixlore.dev>
In-Reply-To: <590696@nixpkgs.nixlore.dev>
References: <590696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590696#issuecomment-7051278464
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590696`
Commit: [`3645e4c6e764ba4b5e2ea09fea9965e2f1040648`](https://github.com/NixOS/nixpkgs/commit/3645e4c6e764ba4b5e2ea09fea9965e2f1040648) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3645e4c6e764ba4b5e2ea09fea9965e2f1040648..pull/590696/head))
Merge: [`56c2589cb7bbef640c054796eeb689d7363d75d7`](https://github.com/NixOS/nixpkgs/commit/56c2589cb7bbef640c054796eeb689d7363d75d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44821072095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k95r933pza8r0vqzdf5ii63hw4sk3dgk-python3.14-developer-disk-image-0.3.1 \
  /nix/store/5lcg0nyn9jy503id1za21knlaccbjj4x-python3.13-developer-disk-image-0.3.1 \
  /nix/store/305y755zq2zvgx9zgz3lc30n73086g51-python3.14-developer-disk-image-0.3.1-dist \
  /nix/store/ji7ks79j0h15i32jkz2y2gcdzgj6kahh-python3.13-developer-disk-image-0.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pchykkiz7fmhl1qgfafsm075gnab7zg-python3.14-developer-disk-image-0.3.1 \
  /nix/store/gk2p23qb7cllv5bqlgr97gavw28i5d4i-python3.14-developer-disk-image-0.3.1-dist \
  /nix/store/g1sfks91jmh5jyvd6kk7wrcp9h3mgggz-python3.13-developer-disk-image-0.3.1-dist \
  /nix/store/am8r02zzrq2d7br4xky9fq151d4vn192-python3.13-developer-disk-image-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cf4wll2ikpzfhzxha2i6cawyc99w4h6g-python3.13-developer-disk-image-0.3.1-dist \
  /nix/store/6m8670ispq341yzdg7403zi67slfla7a-python3.14-developer-disk-image-0.3.1 \
  /nix/store/vrc6vp2wi6vrnf5kvkm5p4lcq7svkgs6-python3.13-developer-disk-image-0.3.1 \
  /nix/store/2j90djv7qdmkinsaylskrjwwrshmb30z-python3.14-developer-disk-image-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.developer-disk-image
- python313Packages.developer-disk-image

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.developer-disk-image
- python313Packages.developer-disk-image

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.developer-disk-image
- python314Packages.developer-disk-image
