From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html5-parser: 0.4.12 -> 0.5.0
Date: Wed, 21 Oct 2026 23:35:34 +0000
Message-ID: <567701.c6328956586@nixpkgs.nixlore.dev>
In-Reply-To: <567701@nixpkgs.nixlore.dev>
References: <567701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567701#issuecomment-6328956586
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567701`
Commit: [`0a9a617a51d775220e27963854ad801de6da403e`](https://github.com/NixOS/nixpkgs/commit/0a9a617a51d775220e27963854ad801de6da403e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a9a617a51d775220e27963854ad801de6da403e..pull/567701/head))
Merge: [`8710d4e7c958da75b07a6fffeeb220d8488eeeb5`](https://github.com/NixOS/nixpkgs/commit/8710d4e7c958da75b07a6fffeeb220d8488eeeb5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39686791569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2c5bz32wk0n7ic92yz7rk924gijsxx4-python3.14-html5-parser-0.5.0 \
  /nix/store/cih2h11mm3dc5hyw1zggz9dfi7jxp22n-python3.14-html5-parser-0.5.0-dist \
  /nix/store/mazr0j5dfwz2waxyil97h8nz5k0dj9cf-python3.13-html5-parser-0.5.0-dist \
  /nix/store/2ngjf4add8r84ykmxzh07mcwlm49c1v2-calibre-9.16.0 \
  /nix/store/52r9f9i0i4i2h8f9ywi8fzmz4884f5mb-python3.13-html5-parser-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lq5fnlk67ib3wq3i9f42ij0mlqwwpmd-python3.14-html5-parser-0.5.0-dist \
  /nix/store/y8hxknyymcy8iswd1rbkjj53bjxw15x1-python3.13-html5-parser-0.5.0-dist \
  /nix/store/856h1v3gw8wa5ngchmk4hzqpcqcb0vmp-python3.14-html5-parser-0.5.0 \
  /nix/store/aqkrj20a5fhkbarrc0kdmry22pll6wyx-calibre-9.16.0 \
  /nix/store/idckn79dvhsl3x029jax24rzzi21a76b-python3.13-html5-parser-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gds132rrcs4x1k4aib9qz4ki00lzwfpf-python3.13-html5-parser-0.5.0 \
  /nix/store/dbhmw6fpc88dlkvx2i1ixdny2ly7qv1f-python3.14-html5-parser-0.5.0-dist \
  /nix/store/7kln8x8m3lbadpi69hn4087a7663aprg-python3.14-html5-parser-0.5.0 \
  /nix/store/xy94dj7gj1x95rqcxda1lcarwpfmnplb-python3.13-html5-parser-0.5.0-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- unbook
- calibre
- convertx

  :white_check_mark: 3 packages built:

- calibre-no-speech
- python313Packages.html5-parser
- python314Packages.html5-parser

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- unbook
- calibre
- convertx

  :white_check_mark: 3 packages built:

- calibre-no-speech
- python313Packages.html5-parser
- python314Packages.html5-parser

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.html5-parser
- python314Packages.html5-parser
