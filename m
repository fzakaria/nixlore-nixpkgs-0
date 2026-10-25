From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reptor: 0.34 -> 0.35
Date: Sun, 25 Oct 2026 05:29:55 +0000
Message-ID: <544653.c6393931373@nixpkgs.nixlore.dev>
In-Reply-To: <544653@nixpkgs.nixlore.dev>
References: <544653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544653#issuecomment-6393931373
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 544653 --eval local`
Commit: [`bff68f526dd04f05483d0bb59f594b92bb54fbf4`](https://github.com/NixOS/nixpkgs/commit/bff68f526dd04f05483d0bb59f594b92bb54fbf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bff68f526dd04f05483d0bb59f594b92bb54fbf4..pull/544653/head))
Merge: [`e139d6bdb75214b8dbe50ad90417ffab34f3e349`](https://github.com/NixOS/nixpkgs/commit/e139d6bdb75214b8dbe50ad90417ffab34f3e349)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40164726321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0m0mbpxs59fhs8pfcvmr3914h709fpi-python3.14-reptor-0.35 \
  /nix/store/pqiqxm3ikwcjgb7djgwv5fbrgccvlmd4-python3.14-reptor-0.35 \
  /nix/store/48knwzvf7cx3lylpyqq5cr8aqsln23r2-python3.13-reptor-0.35 \
  /nix/store/8aa5x85gb7gg3qbiwf73rsi3jnd7lzh7-python3.14-reptor-0.35-dist \
  /nix/store/lfgvlwj9sbv1cfpx5rkizmp7d48gzkrw-python3.13-reptor-0.35-dist \
  /nix/store/yam05jlrkqkjrjs8zbbrznbnlfigq7lz-python3.14-reptor-0.35-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slls6j0cxicq8mvjd9mkadvbdjyrz1js-python3.14-reptor-0.35 \
  /nix/store/jzrp8hhjmfdkp87z2a5r20061ivi05js-python3.13-reptor-0.35-dist \
  /nix/store/2xw0kjaxiji0v988ipz4i5vzhxdx55nx-python3.14-reptor-0.35 \
  /nix/store/gs92qlgck4xzps6aaabrlw2dhfngg1m1-python3.14-reptor-0.35-dist \
  /nix/store/v3jnd2y3k7fqyplxh1v5k4w5xdrd0zsp-python3.13-reptor-0.35 \
  /nix/store/qba7ryyllzp9nrga6cyqjqf203bdfp6y-python3.14-reptor-0.35-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/07yz07kg0jcgb1ivi3yz0kawjabpyfc4-python3.13-reptor-0.35-dist \
  /nix/store/d1xx2js1w6zq2ql5f4ys9sfi88lwhccl-python3.14-reptor-0.35-dist \
  /nix/store/3rzir2d7wlg1x3mm0wl60qc3sslppn30-python3.14-reptor-0.35-dist \
  /nix/store/c2q1sb3xbvsqzy0z10h9dfv1lq8gahff-python3.14-reptor-0.35 \
  /nix/store/vj3sh2ldayajbai53vzq2qjbamd94v59-python3.14-reptor-0.35 \
  /nix/store/9733ha26bax6hy9ld7fghd2wcngxy4z7-python3.13-reptor-0.35
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- reptor
- python314Packages.reptor
- python313Packages.reptor

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.reptor
- reptor
- python314Packages.reptor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.reptor
- python314Packages.reptor
- reptor
