From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yaziPlugins: update on 2026-09-10
Date: Thu, 10 Sep 2026 17:29:25 +0000
Message-ID: <561884.c5622770350@nixpkgs.nixlore.dev>
In-Reply-To: <561884@nixpkgs.nixlore.dev>
References: <561884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561884#issuecomment-5622770350
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561884`
Commit: [`031050e4b055b87f58bbf482148e764b9555b5ed`](https://github.com/NixOS/nixpkgs/commit/031050e4b055b87f58bbf482148e764b9555b5ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/031050e4b055b87f58bbf482148e764b9555b5ed..pull/561884/head))
Merge: [`ac6f4ee166577ce4b5fb0e1d0facba879d897183`](https://github.com/NixOS/nixpkgs/commit/ac6f4ee166577ce4b5fb0e1d0facba879d897183)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/34508122501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8lgcwmwlnfhjrc1ww6ksz9mr63d4y4v0-gvfs.yazi-0-unstable-2026-09-08 \
  /nix/store/fj07w83phw73lr8ma5vxrs8fklv1lm76-vcs-files.yazi-0-unstable-2026-09-09 \
  /nix/store/y7r2disr0d38ki98ld90kr85f20nqdbm-drag.yazi-0-unstable-2026-09-08 \
  /nix/store/lfc48zsknyh3j19lxn5mn2cs9cwgz5b4-restore.yazi-0-unstable-2026-09-08 \
  /nix/store/xva8754lcmwbaxzpcxp8sby922ys01wa-mediainfo.yazi-0-unstable-2026-09-08 \
  /nix/store/9x7f0waph4iw8291yxcpj0lhwcf784nr-zoom.yazi-0-unstable-2026-09-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y9d3c5hw4qckwl5ssfs0fk23y1x7k9aw-restore.yazi-0-unstable-2026-09-08 \
  /nix/store/b5w7hzirq1dfmfq6yannlhc4wx448b1m-drag.yazi-0-unstable-2026-09-08 \
  /nix/store/hjzjzb58x65s4rxzcfv576nbyarglxkz-zoom.yazi-0-unstable-2026-09-09 \
  /nix/store/8783ld4if9c7z49chqs7da637fx8d9rl-mediainfo.yazi-0-unstable-2026-09-08 \
  /nix/store/14fvqw9ik4r0sadbhdvbyfb9v6lwcbhn-vcs-files.yazi-0-unstable-2026-09-09 \
  /nix/store/5pncnp9f52dylkrx6wkpw2wi7knln374-gvfs.yazi-0-unstable-2026-09-08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sagjy1jbq1q3bcg5g1y20ivvmcwmkzcm-zoom.yazi-0-unstable-2026-09-09 \
  /nix/store/saq8p3k4rrkf33zl3lzx631dxrrh17ih-mediainfo.yazi-0-unstable-2026-09-08 \
  /nix/store/sbzc34qpgphmk6g2idpd22l6cvdyr99y-drag.yazi-0-unstable-2026-09-08 \
  /nix/store/gdx4932vdl9kwdxnc5bldzfr7j9np352-restore.yazi-0-unstable-2026-09-08 \
  /nix/store/wpxfb36bmp096pgm9m9r6fyi1vl4j3g2-vcs-files.yazi-0-unstable-2026-09-09
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.drag
- yaziPlugins.gvfs
- yaziPlugins.mediainfo
- yaziPlugins.restore
- yaziPlugins.vcs-files
- yaziPlugins.zoom

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.drag
- yaziPlugins.gvfs
- yaziPlugins.mediainfo
- yaziPlugins.restore
- yaziPlugins.vcs-files
- yaziPlugins.zoom

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- yaziPlugins.drag
- yaziPlugins.mediainfo
- yaziPlugins.restore
- yaziPlugins.vcs-files
- yaziPlugins.zoom
