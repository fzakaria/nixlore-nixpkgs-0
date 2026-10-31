From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-stream-rs-tokenizer: 0.5.1 -> 0.5.5
Date: Sat, 31 Oct 2026 13:43:42 +0000
Message-ID: <476405.c6544150783@nixpkgs.nixlore.dev>
In-Reply-To: <476405@nixpkgs.nixlore.dev>
References: <476405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476405#issuecomment-6544150783
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 476405`
Commit: [`ea4afed179eaefe9087735c962233f9d561e106b`](https://github.com/NixOS/nixpkgs/commit/ea4afed179eaefe9087735c962233f9d561e106b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea4afed179eaefe9087735c962233f9d561e106b..pull/476405/head))
Merge: [`4c42dfee533985ef66c923321344b17e56652309`](https://github.com/NixOS/nixpkgs/commit/4c42dfee533985ef66c923321344b17e56652309)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41206426605/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zdvnq380xq6847ijj81rlxfvrhi7l4pk-python3.13-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/914fp0lyvh6ldmd2i8lhya4n8ig4ldd6-python3.13-json-stream-2.5.1 \
  /nix/store/z5gn4lz497q8yd8li3qzw2d05c9kgp9h-python3.14-json-stream-2.5.1-dist \
  /nix/store/gdg76nrwns05cnrcckwgypfsv51kbhxn-mitmproxy2swagger-0.15.0-dist \
  /nix/store/x1x3cyz60wa984iyfbyb7vplh3kzfvk0-python3.13-json-stream-rs-tokenizer-0.5.4-dist \
  /nix/store/mlg4a5pgdkiq7lwa87bbyfqphagzz912-python3.14-json-stream-rs-tokenizer-0.5.4-dist \
  /nix/store/22vxz0bzxka2fmm5lq8d1kyrdk5dfabz-python3.13-json-stream-2.5.1-dist \
  /nix/store/pra7p4lrcrbkzwq3dj8qx11q0gsm6rwc-python3.14-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/lbcdy401lxa5i4yz8jycas30niyrf377-python3.14-json-stream-2.5.1 \
  /nix/store/g622dj14ycc4klj7s14dqwmk70xdsffi-mitmproxy2swagger-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abs4z4qn3lfbhx2lf2kf68hqb33brmza-python3.13-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/7jgqzbpyhj70n6jh4fp6sr0fqh4668gk-python3.14-json-stream-2.5.1-dist \
  /nix/store/lpiay7hxqsnkf7a685rjmhn70csmjbvd-python3.14-json-stream-rs-tokenizer-0.5.4-dist \
  /nix/store/hqh9w6xbkipzz9v9czw62q1aghsb09li-python3.14-json-stream-2.5.1 \
  /nix/store/k00h3c6kx9q7xi5wlmh658r7xs7l1l3c-python3.13-json-stream-rs-tokenizer-0.5.4-dist \
  /nix/store/9h39i1kdadmldjhfsf3f2cpzvkjl4gap-python3.14-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/7f05b1haflq6dvzvi46fiaddsgmyxn5x-python3.13-json-stream-2.5.1 \
  /nix/store/n3xd2hwaq00yxrc2mf14f5g35j4k03jp-mitmproxy2swagger-0.15.0-dist \
  /nix/store/5lqmf4zy6x267c3dii39n585hj5y2rcw-mitmproxy2swagger-0.15.0 \
  /nix/store/0cwinq71bg264z741iixwrjdmx1i90af-python3.13-json-stream-2.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sv25l4i8k61g05hv7c95as9k5rzij8y2-python3.14-json-stream-2.5.1-dist \
  /nix/store/4igg75zwyp3sxn4gnb55fa8ncqbnl8c5-python3.14-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/7a5zxykilswcpb6183pj112bysjrb1qc-python3.14-json-stream-rs-tokenizer-0.5.4-dist \
  /nix/store/c5n2sndwp1ysw0pyrvz23wrqxz6nap5z-python3.14-json-stream-2.5.1 \
  /nix/store/f2xfx8q4v21ly1sjxavd0c5h5a7890ip-python3.13-json-stream-2.5.1 \
  /nix/store/xacy926cpa1p713s2q11jppsavil92xi-python3.13-json-stream-2.5.1-dist \
  /nix/store/hyf912nyra4hys198h54848jgsgnda3x-python3.13-json-stream-rs-tokenizer-0.5.4 \
  /nix/store/2za8y271n3lp1i95z82pi9a9mgans567-mitmproxy2swagger-0.15.0 \
  /nix/store/32a0iqwvc38bp9nla3jni5zw08qiyr8s-mitmproxy2swagger-0.15.0-dist \
  /nix/store/x0jh7qydasj7q7ckkxwj07k9lxr5vnfg-python3.13-json-stream-rs-tokenizer-0.5.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.json-stream-rs-tokenizer
- python314Packages.json-stream
- python314Packages.json-stream-rs-tokenizer
- python313Packages.json-stream
- mitmproxy2swagger

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.json-stream-rs-tokenizer
- python314Packages.json-stream
- python314Packages.json-stream-rs-tokenizer
- python313Packages.json-stream
- mitmproxy2swagger

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- mitmproxy2swagger
- python313Packages.json-stream
- python313Packages.json-stream-rs-tokenizer
- python314Packages.json-stream
- python314Packages.json-stream-rs-tokenizer
