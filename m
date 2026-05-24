From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-05-24
Date: Sun, 24 May 2026 15:39:25 +0000
Message-ID: <523634.c4529190652@nixpkgs.nixlore.dev>
In-Reply-To: <523634@nixpkgs.nixlore.dev>
References: <523634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523634#issuecomment-4529190652
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523634`
Commit: [`d43340cedbc56b2b227d5fecce01b8f357f851c4`](https://github.com/NixOS/nixpkgs/commit/d43340cedbc56b2b227d5fecce01b8f357f851c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d43340cedbc56b2b227d5fecce01b8f357f851c4..pull/523634/head))
Merge: [`474be38ee3de677051206e34867545bde7a150f7`](https://github.com/NixOS/nixpkgs/commit/474be38ee3de677051206e34867545bde7a150f7)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26365397217

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lxpx3a4v5ksn73qiqc3ynvbdw0dls71q-clipboard.yazi-0-unstable-2026-05-22 \
  /nix/store/fybsh14igb3csqjkqnpfxlb4arayxwcy-close-and-restore-tab.yazi-0-unstable-2026-05-23
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x5ygazk3idd3hpa2zlzyfxm98b5cf6xr-clipboard.yazi-0-unstable-2026-05-22 \
  /nix/store/dnxddc449pganwsijw9v7if7wqb4q3sg-close-and-restore-tab.yazi-0-unstable-2026-05-23
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523634-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jxqqk3ilvdc0p43h53y852q959d0fp44-clipboard.yazi-0-unstable-2026-05-22 \
  /nix/store/lk7yb408vfxidbc5rk33xg5v4m2wcg5c-close-and-restore-tab.yazi-0-unstable-2026-05-23
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523634-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gdqh6xl9cq02rs0apm0gfyjyzjcczh8q-clipboard.yazi-0-unstable-2026-05-22 \
  /nix/store/zrzdj5hsh0n96af75rghvinjfnfqwv0l-close-and-restore-tab.yazi-0-unstable-2026-05-23
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.close-and-restore-tab
