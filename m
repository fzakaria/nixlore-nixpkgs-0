From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-valid: 4.6.1 -> 4.6.4
Date: Fri, 27 Nov 2026 03:55:40 +0000
Message-ID: <593927.c7209381187@nixpkgs.nixlore.dev>
In-Reply-To: <593927@nixpkgs.nixlore.dev>
References: <593927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593927#issuecomment-7209381187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593927`
Commit: [`ec708fb362a228000becf3bc463abc92c8b51466`](https://github.com/NixOS/nixpkgs/commit/ec708fb362a228000becf3bc463abc92c8b51466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec708fb362a228000becf3bc463abc92c8b51466..pull/593927/head))
Merge: [`3dc9be982935103d1c7624040812c76219137266`](https://github.com/NixOS/nixpkgs/commit/3dc9be982935103d1c7624040812c76219137266)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936105441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qj0k0bkvsd3kswiycbbbip9n3i01l4hc-python3.14-stac-valid-4.6.4 \
  /nix/store/3rqsg8ywlbgaby6v7yksjc4fniz15d2g-python3.13-stac-valid-4.6.4 \
  /nix/store/34i61xbyvv9wx0clr1zjs69lkwxr65la-python3.14-stac-valid-4.6.4-dist \
  /nix/store/4x2pzjidczcpl75vcsg09wg6fqz25icr-python3.14-stac-valid-4.6.4 \
  /nix/store/755sixwh24iby2fc7l8ajnk17lv1jdj5-python3.14-stac-valid-4.6.4-dist \
  /nix/store/dgj772xmnm8qr2sfilgvqcfdh98h6xhb-python3.13-stac-valid-4.6.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jrb1x34q73dn1vvmsmf92rs6fbgcvzyn-python3.13-stac-valid-4.6.4 \
  /nix/store/pgyjs09zij722ylgy3xs5w10zi1nclgw-python3.14-stac-valid-4.6.4-dist \
  /nix/store/y3xbddzsjqv07awcr2k84nj2438xcf4l-python3.13-stac-valid-4.6.4-dist \
  /nix/store/63v7p5gphnv29f8vwdkfp3sc3pwxc1jx-python3.14-stac-valid-4.6.4 \
  /nix/store/4hz1a5kk350ch3j689wyns99qilkjp0w-python3.14-stac-valid-4.6.4 \
  /nix/store/pp73bqxab0vai6g8h2glv4iw8mqiz1n6-python3.14-stac-valid-4.6.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvaw3n6xljd23000ppzn4bk1rwir9f9m-python3.14-stac-valid-4.6.4 \
  /nix/store/6g10v8apzwl6r34lnqh0khr5vwbd0ccr-python3.13-stac-valid-4.6.4-dist \
  /nix/store/i655mdc0bf7hdsadfpqxqbbzshb9lmcq-python3.14-stac-valid-4.6.4 \
  /nix/store/412dblgpw30wx8hfknkr3jfsa6ggvhm3-python3.14-stac-valid-4.6.4-dist \
  /nix/store/0ya10f7aly7jvilc0g33pphxbz23pv2n-python3.13-stac-valid-4.6.4 \
  /nix/store/z7hfs2zqf7bhcilxwk0767h0si91dzzb-python3.14-stac-valid-4.6.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- stac-valid
- python314Packages.stac-valid
- python313Packages.stac-valid

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.stac-valid
- stac-valid
- python313Packages.stac-valid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.stac-valid
- python314Packages.stac-valid
- stac-valid
