From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-swagger-ui: 5.34.1 -> 5.36.0
Date: Thu, 26 Nov 2026 02:16:14 +0000
Message-ID: <593169.c7180631534@nixpkgs.nixlore.dev>
In-Reply-To: <593169@nixpkgs.nixlore.dev>
References: <593169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593169#issuecomment-7180631534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593169`
Commit: [`dd8fd52a350c689f98da035550d931a3bbacb871`](https://github.com/NixOS/nixpkgs/commit/dd8fd52a350c689f98da035550d931a3bbacb871) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd8fd52a350c689f98da035550d931a3bbacb871..pull/593169/head))
Merge: [`43cfd99fb51f4288f6993672f60f15cbd61c6846`](https://github.com/NixOS/nixpkgs/commit/43cfd99fb51f4288f6993672f60f15cbd61c6846)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739456197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nll1i7j3qww0yaf5lr6fincqvf48gag-python3.13-flask-swagger-ui-5.36.0 \
  /nix/store/1x0q5gfzhz9gn1y15llqkn8c96r4pz7s-python3.14-libretranslate-1.10.0 \
  /nix/store/59rs058qwz13j5mjc0yzs8rja24jmnkr-python3.13-libretranslate-1.10.0 \
  /nix/store/9fd6d2j94vmhw74l55l4gy1r4a5ynps0-python3.13-libretranslate-1.10.0-dist \
  /nix/store/ygmyg8fhjpdnyy0g0xjyv5z0b6lrz7ns-python3.14-flask-swagger-ui-5.36.0 \
  /nix/store/clphc4g0znkqs727y05di049g4nl36q8-python3.14-flask-swagger-ui-5.36.0-dist \
  /nix/store/i76422xkrcybbifdj5q5kxnk6i01d9a0-python3.14-libretranslate-1.10.0-dist \
  /nix/store/bss4fg3nflmjsz7g4vr78xms7l1rw0pl-python3.14-libretranslate-1.10.0-dist \
  /nix/store/dffirs9m0vnrvahysh4ypyvz24wy91z7-python3.13-flask-swagger-ui-5.36.0-dist \
  /nix/store/b369ssq7svy5dlnkjzzm6mq8x0icpwih-python3.14-libretranslate-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8zr45r8jf2ak26l74y3bq7qr49z658gl-python3.13-libretranslate-1.10.0-dist \
  /nix/store/bfdzm5zkwfkli6p02x4xx9lh7095qlpl-python3.13-libretranslate-1.10.0 \
  /nix/store/9ns4954x5x993r83y4zs4hn3m9f4wy05-python3.14-libretranslate-1.10.0-dist \
  /nix/store/mk90q3ak0wx8aqghv6af01fyiw8l9j5r-python3.14-libretranslate-1.10.0-dist \
  /nix/store/i219pgjwpw48wznvmylzn9cq5f6izqpd-python3.14-flask-swagger-ui-5.36.0 \
  /nix/store/8f1g5calyph4793gxq679q927xdq113y-python3.14-flask-swagger-ui-5.36.0-dist \
  /nix/store/jas8rqxmajfk9f38hgjlbpw7qm49bkb8-python3.14-libretranslate-1.10.0 \
  /nix/store/28cygvxf3mi9a5cypgk7pi7rmp5is7q9-python3.13-flask-swagger-ui-5.36.0-dist \
  /nix/store/bn3s04nim13vxdy0dd39vb926wjvpy0d-python3.13-flask-swagger-ui-5.36.0 \
  /nix/store/85p8hm11hjdvdx9qiqgrrxaylw5s066r-python3.14-libretranslate-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/662cspdy56hmy3cvavjrfk9d3j387i61-python3.14-libretranslate-1.10.0 \
  /nix/store/bv1ih08350nnbkdgnk184d1rkib41xma-python3.14-libretranslate-1.10.0 \
  /nix/store/3ycybsx6g6n39sprama80h95bblnbgdz-python3.14-libretranslate-1.10.0-dist \
  /nix/store/218g5w63wc8qnrxjbk5n4rlm76wfbrhz-python3.13-flask-swagger-ui-5.36.0-dist \
  /nix/store/kz0h4pcnl7n818zvcrwx6w4fmf9g4vwg-python3.14-flask-swagger-ui-5.36.0 \
  /nix/store/j6pyr28gmrhd5ird3zcw714xiwqb3v7p-python3.14-libretranslate-1.10.0-dist \
  /nix/store/lc6b23qbvg9pb7wjh3nihbg09f1jzwqf-python3.13-flask-swagger-ui-5.36.0 \
  /nix/store/2vb4apfj31vd2l23mni8y28ms3zyj245-python3.14-flask-swagger-ui-5.36.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.flask-swagger-ui
- python314Packages.flask-swagger-ui
- python313Packages.libretranslate
- python314Packages.libretranslate
- libretranslate

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.flask-swagger-ui
- python314Packages.flask-swagger-ui
- libretranslate
- python314Packages.libretranslate
- python313Packages.libretranslate

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.libretranslate

  :white_check_mark: 4 packages built:

- libretranslate
- python313Packages.flask-swagger-ui
- python314Packages.flask-swagger-ui
- python314Packages.libretranslate
