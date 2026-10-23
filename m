From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbthrift: 2026.07.27.00 -> 2026.08.03.00
Date: Fri, 23 Oct 2026 11:04:12 +0000
Message-ID: <553466.c6363434476@nixpkgs.nixlore.dev>
In-Reply-To: <553466@nixpkgs.nixlore.dev>
References: <553466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553466#issuecomment-6363434476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553466`
Commit: [`ff639438264076a678c2cb94a4b2fcd643aa2567`](https://github.com/NixOS/nixpkgs/commit/ff639438264076a678c2cb94a4b2fcd643aa2567) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff639438264076a678c2cb94a4b2fcd643aa2567..pull/553466/head))
Merge: [`5aaa1d51658f54adc5b596edf6230a0627da8a63`](https://github.com/NixOS/nixpkgs/commit/5aaa1d51658f54adc5b596edf6230a0627da8a63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39938629210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifbz052h8dz2rmlifzrbyac99idq7i3c-rs-git-fsmonitor-0.2.0 \
  /nix/store/fnxl3k49n4vlnjj5nkza1zqsmzgvy8ll-python3.13-pywatchman-3.0.0 \
  /nix/store/6l04sv85lx45p8d4j3f6hl6macnpr4c7-fbthrift-2026.08.03.00 \
  /nix/store/b2hrirpnlnmdak0smg0f7lsdvp7y4p6z-python3.14-pywatchman-3.0.0 \
  /nix/store/n2b24q5bpxnid89cir5avmba720hzs46-fb303-2026.07.27.00 \
  /nix/store/il8isg04khgx824v8x85dhk5i60qrdm2-fbthrift-2026.08.03.00-lib \
  /nix/store/j68262124jcfwgd1hlb65yfdsrrc5hv8-edencommon-2026.07.27.00-dev \
  /nix/store/ls9y69rcpvdbcdxbqnxp7m38vafh0ygf-fb303-2026.07.27.00-dev \
  /nix/store/iw5xbkr189g9pf975bh0w4rmzvl1p17a-python3.14-pywatchman-3.0.0-dist \
  /nix/store/drpbm7nmyk0vy9b9f0fkc05a9p7ppy46-python3.13-pywatchman-3.0.0-dist \
  /nix/store/ish9yx740wf4q3wvdi7v3kvg9far9n8z-edencommon-2026.07.27.00 \
  /nix/store/aijbzfdgy2wssgnhwp98ab9h5jp9jfx6-watchman-2026.07.27.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzyha6dsf3crdxl4l5m002pc0fs11fsd-fb303-2026.07.27.00 \
  /nix/store/8psx927g22gb70slxnigas28fj6fyxbl-fb303-2026.07.27.00-dev \
  /nix/store/0kl3y89562cv2ql74r76dd3nyw91h5zj-fbthrift-2026.08.03.00-lib \
  /nix/store/hdm7v5yfa7r3saibzgd4namy843y0wrr-fbthrift-2026.08.03.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6an8713qnwg90jlaz3pwgw5gd1c7nsil-fb303-2026.07.27.00 \
  /nix/store/27a3dkhfb8w3j3xzyllyvzns57kdmn1y-fb303-2026.07.27.00-dev \
  /nix/store/gc6c6jh4bpkyk1vxgmhcx73j8yy5dyk3-fbthrift-2026.08.03.00-lib \
  /nix/store/l4cka469y1maq2v0rg0k9m5pywdabcmh-fbthrift-2026.08.03.00
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- fbthrift
- fb303
- edencommon
- rs-git-fsmonitor
- watchman
- python313Packages.pywatchman
- python314Packages.pywatchman

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- edencommon
- python313Packages.pywatchman
- watchman
- rs-git-fsmonitor
- python314Packages.pywatchman

  :white_check_mark: 2 packages built:

- fb303
- fbthrift

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- edencommon
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 2 packages built:

- fb303
- fbthrift
