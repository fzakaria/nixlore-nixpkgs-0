From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Tue, 27 Jan 2026 14:56:34 +0000
Message-ID: <483843.c3805689062@nixpkgs.nixlore.dev>
In-Reply-To: <483843@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#issuecomment-3805689062
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483843`
Commit: [`2549b02fff441e03438e28c087eed1413c876750`](https://github.com/NixOS/nixpkgs/commit/2549b02fff441e03438e28c087eed1413c876750) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2549b02fff441e03438e28c087eed1413c876750..pull/483843/head))
Merge: [`a16faf5274c8da08f412c95c5a63fcadd0f87570`](https://github.com/NixOS/nixpkgs/commit/a16faf5274c8da08f412c95c5a63fcadd0f87570)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21398625027

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483843-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/gpn2mdsz60h3h9i3h1bjcvspjxf85ymh-fcitx5-mozc-2.30.5544.102 \
  /nix/store/ra5sz1xn56jj91bwbn76clyc3rc2lxix-fcitx5-mozc-2.30.5544.102 \
  /nix/store/2ywvdx01vk5xxddrw365wp4yn0b357i5-mozc-2.30.5544.102 \
  /nix/store/51bsd0fqg8bznzhvgg3bn7jzyf8jqn2c-mozc-2.30.5544.102 \
  /nix/store/b4k65ncr79iafrgf5if4xrf0bnfi7zbs-mozc-2.30.5544.102 \
  /nix/store/kk6q0403ff9ig00la5s0i7r971j9gqwb-mozc-2.30.5544.102 \
  /nix/store/nna400vyj0xcivizln502ayhpmdwwrpz-nixpkgs-manual
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483843-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/90dm99m5mjxm8g13n9pbh5mqq7xadr3n-fcitx5-mozc-2.30.5544.102 \
  /nix/store/3ldp4kx6dzv4g63hk466p3kq9nwj62h4-fcitx5-mozc-2.30.5544.102 \
  /nix/store/938qpxc2s33lp43di1a5fjwwaqswnsym-mozc-2.30.5544.102 \
  /nix/store/73r6vqprzscxim3aqbr09sdfkd02xkjm-mozc-2.30.5544.102 \
  /nix/store/8lv3s97mkbhfq27i8crphpslmdfrkvcs-mozc-2.30.5544.102 \
  /nix/store/y3anr533k1l249mhwwcypf6llkm4clx1-mozc-2.30.5544.102 \
  /nix/store/wwlja4g5fnlklqx33jal9514fc51za7c-nixpkgs-manual
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-engines.mozc
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-engines.mozc
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- nixpkgs-manual
