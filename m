From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-02-28
Date: Sat, 28 Feb 2026 17:47:54 +0000
Message-ID: <495258.c3977490204@nixpkgs.nixlore.dev>
In-Reply-To: <495258@nixpkgs.nixlore.dev>
References: <495258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495258#issuecomment-3977490204
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495258`
Commit: [`0bdd77e83c8ee4cfd13b3f3436d6bcf092d64333`](https://github.com/NixOS/nixpkgs/commit/0bdd77e83c8ee4cfd13b3f3436d6bcf092d64333) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bdd77e83c8ee4cfd13b3f3436d6bcf092d64333..pull/495258/head))
Merge: [`181c94c4282f75c14a61e2e41742da6d2a9d42f1`](https://github.com/NixOS/nixpkgs/commit/181c94c4282f75c14a61e2e41742da6d2a9d42f1)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22525711272

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495258-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7nv9igr0bb557ya7x03lw5jw5sx8fjk3-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/r5cgfwyfv1jhghf6781k85wzri3ks4jh-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/i07wwmhhywawkar5szb3n6z79xjk1rav-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/8jqdzpv0xy5ry7sfvfiywq95fz4xwn4d-gitui.yazi-0-unstable-2026-02-24 \
  /nix/store/zkgvc6ccfd3lfp14a4fljy4dhdw1w5wr-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/341mq2algf6x92xg0nb3sdqikn18mfhg-rsync.yazi-0-unstable-2026-02-28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495258-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/z07va9fjcjf0n5d4mh4nrix0hgakj41b-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/mwnrmsi7iyxzs8x3knqiv55v3gma49ki-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/f3xxyamigja90vfrs3g5c5nd2gignvx0-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bjyr4vzsh6zc0fbmlv244g3fv503imqn-gitui.yazi-0-unstable-2026-02-24 \
  /nix/store/wzgkpg89r7xw073diya0mjfa6n5jb5fv-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/d9z0jj3k3v3m1w2in473d8hqy20xjpiy-rsync.yazi-0-unstable-2026-02-28
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495258-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6cviyln5c71zc5wha938pdj8a11ywfyx-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bffa81zc0qg4iqv8b93vjbq42rynjy0g-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/jq6dl5q7mn2ap1csx4zhipc8yb5vp9j0-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/lzmwgbivis4649nxxslkjscagzpavy84-gitui.yazi-0-unstable-2026-02-24 \
  /nix/store/bb4v22lhqqcbv53v3c7iv92pkx3pndxc-mactag.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/5ijnn259khl41ycrhpndj7pqc4vmfk4d-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/f6gppa0q5293nnsi4a76izhyhvvgkxq2-rsync.yazi-0-unstable-2026-02-28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495258-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k9048fssrrf6cf1840h2v24c3hnyp8sa-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/p6g710nplzif072182g9y5yxq0f3b001-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/xazbdm2sabvzzr35ngacc2fw9lcmwlfi-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/rzm7z511mgvyz7nhks2sgi47abbqchxp-gitui.yazi-0-unstable-2026-02-24 \
  /nix/store/5pjkzxdpbrzca57xg7698rks9vflcp7a-mactag.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bicqbnbvq0cysvxba6j79q1n2lvc1vcj-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/kyg95i913ag6lyx996g1kwr0br14w3vp-rsync.yazi-0-unstable-2026-02-28
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.gitui
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.gitui
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.gitui
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.gitui
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.rsync
