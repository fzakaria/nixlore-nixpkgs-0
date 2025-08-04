From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: 5.0.9 -> 5.1.0
Date: Mon, 04 Aug 2025 15:52:02 +0000
Message-ID: <430962.c3151317577@nixpkgs.nixlore.dev>
In-Reply-To: <430962@nixpkgs.nixlore.dev>
References: <430962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430962#issuecomment-3151317577
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430962`
Commit: [`3a9fd05d9dc984f35479d9524c1fabe06a0d2cb3`](https://github.com/NixOS/nixpkgs/commit/3a9fd05d9dc984f35479d9524c1fabe06a0d2cb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a9fd05d9dc984f35479d9524c1fabe06a0d2cb3..pull/430962/head))
Merge: [`12048782854148e1ba3f3da8581202e29030d9ae`](https://github.com/NixOS/nixpkgs/commit/12048782854148e1ba3f3da8581202e29030d9ae)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16727354693

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/glq5qkcvlq2kfrcp69p8307zjfkbg6qr-blint-2.4.1 \
  /nix/store/nmxj1hms10n62w939hgywnji47c13mgi-blint-2.4.1-dist \
  /nix/store/p13rzm15611d449h2cksc8wb5h7vy5x6-glitchtip-5.1.0 \
  /nix/store/nv0hbr173i21gx4bna4n63yf0g6gyp8a-python3.12-symbolic-12.16.1 \
  /nix/store/97d5b7gzjb9sd2vliimmxdva3jq634i9-python3.12-symbolic-12.16.1-dist \
  /nix/store/ff3q3hy6vykhfssmmlla08j9bkg18ls6-python3.13-symbolic-12.16.1 \
  /nix/store/0xrrpfbdbd6xg6xjigf8sfgx255n5dpd-python3.13-symbolic-12.16.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430962-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3xhp5p7nmrq593437dfrknhhbgdsh438-blint-2.4.1 \
  /nix/store/mdlcbdbmsy75xz34c4npsvk23361fm83-blint-2.4.1-dist \
  /nix/store/ry2xzrm9dflqj8pxs1js4ai7jkijhy1b-glitchtip-5.1.0 \
  /nix/store/ssfqcbqsvkma8rr61llbyjgx6039ykhk-python3.12-symbolic-12.16.1 \
  /nix/store/lc9vw3cjjm63c6hh920awbik8kwwc16i-python3.12-symbolic-12.16.1-dist \
  /nix/store/kclfzg27qyxxi3x5h670scm40mhiiyvf-python3.13-symbolic-12.16.1 \
  /nix/store/59h3xfq5xvffacvax4rvrkc51si6ihdg-python3.13-symbolic-12.16.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ifbyrd6cq9pwvh067yz2l66yihccjdsg-blint-2.4.1 \
  /nix/store/8mss5lz97gr3472rb9y74mch6bz9y0bh-blint-2.4.1-dist \
  /nix/store/81q63952xl4g89pk2csswqdp98x77r3s-python3.12-symbolic-12.16.1 \
  /nix/store/yf1mlaadlvzyzgrqj46i8gjibxvkn29s-python3.12-symbolic-12.16.1-dist \
  /nix/store/0b520ac1yh2hnmbxp2g2z0hicdanmhzy-python3.13-symbolic-12.16.1 \
  /nix/store/q2bl7p764wnm2m37s0gfajabr99cr9gi-python3.13-symbolic-12.16.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- blint
- blint.dist
- glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- blint
- blint.dist
- glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist
