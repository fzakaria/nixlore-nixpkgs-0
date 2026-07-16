From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaziPlugins: update on 2026-07-16
Date: Thu, 16 Jul 2026 15:53:17 +0000
Message-ID: <542624.c4993918825@nixpkgs.nixlore.dev>
In-Reply-To: <542624@nixpkgs.nixlore.dev>
References: <542624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542624#issuecomment-4993918825
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542624`
Commit: [`8b7b74c9cb17a6bfe7e5f218f37df3a3e632e763`](https://github.com/NixOS/nixpkgs/commit/8b7b74c9cb17a6bfe7e5f218f37df3a3e632e763) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b7b74c9cb17a6bfe7e5f218f37df3a3e632e763..pull/542624/head))
Merge: [`f7fd6350d2bdb1c405e0e2bf203cfde235af36f2`](https://github.com/NixOS/nixpkgs/commit/f7fd6350d2bdb1c405e0e2bf203cfde235af36f2)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29512884874/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mpyvxjf20ps3illm9hjkrw2806ina1rx-mediainfo.yazi-0-unstable-2026-07-13 \
  /nix/store/dyc9p1bzd6cphhj1rzka7bxz5d0ckb03-clipboard.yazi-0-unstable-2026-07-14 \
  /nix/store/pw9hrzxqw8cy7c6bar4jj2xl1p3znb7h-gvfs.yazi-0-unstable-2026-07-13 \
  /nix/store/3v5akfkbk08xms4y84ag7krm7pd7gjyn-keep-preferences.yazi-0-unstable-2026-07-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b691gvr1ybjsfndi4m3c3ramx25bn6c1-keep-preferences.yazi-0-unstable-2026-07-15 \
  /nix/store/88gl38bl0pdy97var94alydzni2sqbcp-clipboard.yazi-0-unstable-2026-07-14 \
  /nix/store/liy17809a1gq0n03ib58g0gjyra6aplj-mediainfo.yazi-0-unstable-2026-07-13 \
  /nix/store/b6zf1yq1azkdgmry6bac6cd4xc9k87vf-gvfs.yazi-0-unstable-2026-07-13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zad8vcv6pkbsnj49c0s61qrzwa8qb4p0-mediainfo.yazi-0-unstable-2026-07-13 \
  /nix/store/a6zpzvi9x1am5f18lk3n5vvypnazgyfl-clipboard.yazi-0-unstable-2026-07-14 \
  /nix/store/p9gmqfz0ybw5qvl3qf7wgrp4jp4kjdk6-keep-preferences.yazi-0-unstable-2026-07-15
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.clipboard
- yaziPlugins.gvfs
- yaziPlugins.keep-preferences
- yaziPlugins.mediainfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.clipboard
- yaziPlugins.gvfs
- yaziPlugins.keep-preferences
- yaziPlugins.mediainfo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.clipboard
- yaziPlugins.keep-preferences
- yaziPlugins.mediainfo
