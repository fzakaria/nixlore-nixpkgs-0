From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direwolf: fix dependency stuff
Date: Wed, 28 Jan 2026 21:23:19 +0000
Message-ID: <484861.c3814005264@nixpkgs.nixlore.dev>
In-Reply-To: <484861@nixpkgs.nixlore.dev>
References: <484861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484861#issuecomment-3814005264
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484861`
Commit: [`54e4ef56f9f7aaf2b90aee07e911d4d4f1f21fb1`](https://github.com/NixOS/nixpkgs/commit/54e4ef56f9f7aaf2b90aee07e911d4d4f1f21fb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54e4ef56f9f7aaf2b90aee07e911d4d4f1f21fb1..pull/484861/head))
Merge: [`b46027aa2286a43bac8a9386d443c180e0dfafd5`](https://github.com/NixOS/nixpkgs/commit/b46027aa2286a43bac8a9386d443c180e0dfafd5)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/21455595717

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484861-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/nv07b2qvlfsp8vixwmbjk0x6s6aw4m98-direwolf-1.8.1-unstable-2026-01-08 \
  /nix/store/yzyxrjw5z6gwaah13i77drbv023dpa8p-direwolf-1.8.1 \
  /nix/store/y6fflzhsrshmj2j1pv1mbqw0qzsbx0ak-openwebrx-1.2.2 \
  /nix/store/maa5c5jznz7ybr2sxs3yy7hqnh77w5r4-openwebrx-1.2.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484861-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/8zixq8595r62fckq6s6bzx06yd9r7jvm-direwolf-1.8.1 \
  /nix/store/pksfj35bwbnc85zyj3bfbfwy4p6vxv7m-direwolf-1.8.1-unstable-2026-01-08 \
  /nix/store/mwrljq0ivdhym7yn8madm4cpsqmc3ajx-openwebrx-1.2.2 \
  /nix/store/64d63nd7np4fjv0sx9xj1hrjd8vvjwfr-openwebrx-1.2.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484861-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/zxgzfg2lwxhj7dlla4f50f8da7jfd61a-direwolf-1.8.1-unstable-2026-01-08 \
  /nix/store/h27jsi68s5sxnkikqbnrmrqz5z9bbwyv-direwolf-1.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484861-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/hfxhwygglncbvvcqfinwjq2gm7s54y03-direwolf-1.8.1 \
  /nix/store/wfpyxv1p6a65vr0an7ji6v7f7gp7i50w-direwolf-1.8.1-unstable-2026-01-08
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- direwolf
- direwolf-unstable
- openwebrx
- openwebrx.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- direwolf
- direwolf-unstable
- openwebrx
- openwebrx.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- direwolf
- direwolf-unstable

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- direwolf
- direwolf-unstable
