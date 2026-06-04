From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.112.0 -> 0.113.0
Date: Thu, 04 Jun 2026 08:07:47 +0000
Message-ID: <527872.c4620239864@nixpkgs.nixlore.dev>
In-Reply-To: <527872@nixpkgs.nixlore.dev>
References: <527872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527872#issuecomment-4620239864
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527872`
Commit: [`c401620d88eb322c0e85eedf3b651c5a60d12b1c`](https://github.com/NixOS/nixpkgs/commit/c401620d88eb322c0e85eedf3b651c5a60d12b1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c401620d88eb322c0e85eedf3b651c5a60d12b1c..pull/527872/head))
Merge: [`f0a99ece8dd48427d82eda92b755d65d1c9a21da`](https://github.com/NixOS/nixpkgs/commit/f0a99ece8dd48427d82eda92b755d65d1c9a21da)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26937508457

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/77246b3vsw0bqw1ahv5a7075qdvl8rjy-grummage-2.0.0 \
  /nix/store/i8a2j652wilzk663084xm5fi6d7s9j9k-grummage-2.0.0-dist \
  /nix/store/d1v8kr70npfcbr2mj8wnd3arkfi27k58-grype-0.113.0 \
  /nix/store/14ghdp8algwqqps8cxmax7dq2j9in8y6-sbomnix-1.7.6 \
  /nix/store/4jm5kfxxbw1h97s5l9awyip9hjxa8w13-sbomnix-1.7.6-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s5pafc69vfgaqbjqvaha2dhdvayarxlj-grummage-2.0.0 \
  /nix/store/1s8dynqwv9ngkl4920r3s40ipri2myig-grummage-2.0.0-dist \
  /nix/store/63p50pzb4aw2y8b99l1v35c5j7f1a8hz-grype-0.113.0 \
  /nix/store/wa04xxalxsr50mvyyf6k719jcr1f0v2y-sbomnix-1.7.6 \
  /nix/store/mfxv7ls9z4vvz6n5rj13x6sbh1mfg8c4-sbomnix-1.7.6-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527872-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/isa1gxmlrysjmj33nzrzpkn54qaliw5v-grummage-2.0.0 \
  /nix/store/6kii63f1yvhbhp06nv6qfc369ayf9c2c-grummage-2.0.0-dist \
  /nix/store/20gzmkwnhcw1bqai7z7q52krnlgh0x8g-grype-0.113.0 \
  /nix/store/h4m99lxdfh9y8bh8c3yrrcqkdb4bvbv4-sbomnix-1.7.6 \
  /nix/store/z1174xkgq3jaraz8f35qy3rdnaaakw8s-sbomnix-1.7.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2wbls2s232x5zwyj1vs4ljph1r8qv8nz-grummage-2.0.0 \
  /nix/store/4854m79cj65f3j6d782kgrmly32d25zr-grummage-2.0.0-dist \
  /nix/store/zsc43bhcgv9zgzkiry0l7mq1vqinbbv6-grype-0.113.0 \
  /nix/store/6wiyrd094a173s7yk3nxxn6cdhkr36mc-sbomnix-1.7.6 \
  /nix/store/wycn8mjl959ypa7zvadgkckqd0y8c0sw-sbomnix-1.7.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- grummage
- grype
- sbomnix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- grummage
- grype
- sbomnix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- grummage
- grype
- sbomnix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- grummage
- grype
- sbomnix
