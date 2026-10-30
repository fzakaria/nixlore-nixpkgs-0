From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ghome-foyer-api: 1.2.3 -> 3.1.0
Date: Fri, 30 Oct 2026 14:53:16 +0000
Message-ID: <575199.c6525726525@nixpkgs.nixlore.dev>
In-Reply-To: <575199@nixpkgs.nixlore.dev>
References: <575199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575199#issuecomment-6525726525
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575199`
Commit: [`596339d3fe00f8a9943619f0782a762eb693fe11`](https://github.com/NixOS/nixpkgs/commit/596339d3fe00f8a9943619f0782a762eb693fe11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/596339d3fe00f8a9943619f0782a762eb693fe11..pull/575199/head))
Merge: [`0b26b841eaf7c56f8b4ab3af3fa045dc5a1f3cf3`](https://github.com/NixOS/nixpkgs/commit/0b26b841eaf7c56f8b4ab3af3fa045dc5a1f3cf3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41074775890/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ian1jrd34knsv3g32a8dlszkv1nzzr5v-python3.14-ghome-foyer-api-3.1.0 \
  /nix/store/9s5ynwjwfb9ijp2fc01zllqag3ffsj8s-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/63h170z1n85f647rhbs2yj6czvf2yh5z-python3.14-glocaltokens-0.7.6 \
  /nix/store/33vbg160h28gs9mcx30x1bah7qvkp5p2-python3.13-glocaltokens-0.7.6 \
  /nix/store/a8nzjyzg8i25kz30bhhd6zn4z2c0h65a-python3.14-ghome-foyer-api-3.1.0-dist \
  /nix/store/1f8f8kyyy75sbm9rmckarsfp577z6zn2-python3.13-ghome-foyer-api-3.1.0 \
  /nix/store/pj1jya1v880fmcwk945azv86dgcx0jks-python3.13-ghome-foyer-api-3.1.0-dist \
  /nix/store/8smz1gyx9r04mzk5hcgr7gcwaz847wm5-python3.13-glocaltokens-0.7.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dygs32rhllfzwymqs0k0v0pkvixag7q2-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/1pyyaccngqgx3h47dd14cj1ljwz1bnzg-python3.13-ghome-foyer-api-3.1.0 \
  /nix/store/4cim23ghzldi2v5yj3iq0i24qisb6s6h-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/nnab3v1b9mcsj62n2dyvj2ncq221icz6-python3.13-glocaltokens-0.7.6 \
  /nix/store/0wi8y4dxap3br102asdvn7vvcm2hk11c-python3.13-ghome-foyer-api-3.1.0-dist \
  /nix/store/2sn41sdsl35wbvyjx8sk68gk2l9lmjrc-python3.14-ghome-foyer-api-3.1.0 \
  /nix/store/qjq04j4k06zy6qc1pgqi6n225dfkyxx2-python3.14-glocaltokens-0.7.6 \
  /nix/store/wrv0qlqbig7z80hkhkp3208y4mf8822n-python3.14-ghome-foyer-api-3.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ab4khv5s65vq1y0p1k7i98ziiq423fr7-python3.14-ghome-foyer-api-3.1.0 \
  /nix/store/l3raxvmb990fpw5chj2zrqdmql7hyx9r-python3.13-glocaltokens-0.7.6 \
  /nix/store/nbrvf2gsw4xj8iyk0970swh12knszrc4-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/96l51lprygz6rbva9lzny8myc027j7n0-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/8z4l843wici7ri9mlnpn4ajla6mq8d63-python3.13-ghome-foyer-api-3.1.0-dist \
  /nix/store/xq99aqwvv5768ngswh62x94plljmnnlg-python3.14-ghome-foyer-api-3.1.0-dist \
  /nix/store/0rcm8m5vkb1l0zd89vnk2j4p0ah1f960-python3.13-ghome-foyer-api-3.1.0 \
  /nix/store/n99kw6lmrd5lkzkjc65ndi47gs6z3m5h-python3.14-glocaltokens-0.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ghome-foyer-api
- python313Packages.ghome-foyer-api
- python313Packages.glocaltokens
- python314Packages.glocaltokens

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ghome-foyer-api
- python314Packages.ghome-foyer-api
- python314Packages.glocaltokens
- python313Packages.glocaltokens

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ghome-foyer-api
- python313Packages.glocaltokens
- python314Packages.ghome-foyer-api
- python314Packages.glocaltokens
