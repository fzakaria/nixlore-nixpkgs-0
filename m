From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-03-10
Date: Wed, 11 Mar 2026 17:58:16 +0000
Message-ID: <498947.c4041057228@nixpkgs.nixlore.dev>
In-Reply-To: <498947@nixpkgs.nixlore.dev>
References: <498947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498947#issuecomment-4041057228
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498947`
Commit: [`082367556b372942018dfa0da645847aad911653`](https://github.com/NixOS/nixpkgs/commit/082367556b372942018dfa0da645847aad911653) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/082367556b372942018dfa0da645847aad911653..pull/498947/head))
Merge: [`4e4a1c0d0f32f52e96b8bd4c15c0245bdbfba1ea`](https://github.com/NixOS/nixpkgs/commit/4e4a1c0d0f32f52e96b8bd4c15c0245bdbfba1ea)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22966782205

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498947-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l2s6wpjxwpvhrfdqmacwmc78gjzar995-mediainfo.yazi-26.1.22-unstable-2026-03-08 \
  /nix/store/52iw0f2nrlsbiv00g91xha7g9i7rry48-ouch.yazi-0-unstable-2026-03-03 \
  /nix/store/vv9l93s6i97aalvmz4ka9qb7hr9hm8da-rsync.yazi-0-unstable-2026-03-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498947-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3g32ri676519qm19xw166c3z1mcxpv0y-mediainfo.yazi-26.1.22-unstable-2026-03-08 \
  /nix/store/lwrrhll2a7bjzhw7qflzrapsfyh84paw-ouch.yazi-0-unstable-2026-03-03 \
  /nix/store/9206v7k8l5blm3nx34w3rjbv2s2syw5z-rsync.yazi-0-unstable-2026-03-07
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498947-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qx80mc27ci88mpkwm0yi54zx8acsn99z-mediainfo.yazi-26.1.22-unstable-2026-03-08 \
  /nix/store/ly1fcdg8rk0rarnz32610aa0chvibqm4-ouch.yazi-0-unstable-2026-03-03 \
  /nix/store/42z348zjcqplcr3kqnrbvg26ixndgdsi-rsync.yazi-0-unstable-2026-03-07
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498947-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7b9lyynxqn8bqrv1laq0sghbkrzi980n-mediainfo.yazi-26.1.22-unstable-2026-03-08 \
  /nix/store/ir0ag9vihyn4c4k52k05ww67kmdvw0nz-ouch.yazi-0-unstable-2026-03-03 \
  /nix/store/b4q848kv25yia6p45g3n1ahrvbz1sl3w-rsync.yazi-0-unstable-2026-03-07
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.rsync

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.rsync

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.rsync

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.ouch
- yaziPlugins.rsync
