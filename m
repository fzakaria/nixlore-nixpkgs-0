From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yaziPlugins: update on 2026-08-17
Date: Mon, 17 Aug 2026 10:02:25 +0000
Message-ID: <553590.c5314617047@nixpkgs.nixlore.dev>
In-Reply-To: <553590@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590#issuecomment-5314617047
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553590`
Commit: [`9ee7a49fd373134a9d75800ce752bc8cc57fdeae`](https://github.com/NixOS/nixpkgs/commit/9ee7a49fd373134a9d75800ce752bc8cc57fdeae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ee7a49fd373134a9d75800ce752bc8cc57fdeae..pull/553590/head))
Merge: [`18b35e593ae4a8dd50b4f8f994c2129563438543`](https://github.com/NixOS/nixpkgs/commit/18b35e593ae4a8dd50b4f8f994c2129563438543)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32017748888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sl8lha14nhnliyyfai6iyvlk4jrmrsz1-git.yazi-0-unstable-2026-08-12 \
  /nix/store/hmwq5zblphvw534z6jx9yfgc5vzj992h-gvfs.yazi-0-unstable-2026-08-09 \
  /nix/store/2yhpgsy64r8f2qav7abf99l5m1xmdzxa-yamb.yazi-0-unstable-2026-08-08 \
  /nix/store/0zafc4378klhws4w03j2vsq7rdh86nya-split-tabs.yazi-0-unstable-2026-08-17 \
  /nix/store/1w3arzz7zcqfvm1qy34c63wm6k7nfa9m-rich-preview.yazi-0-unstable-2026-08-07 \
  /nix/store/yydkm5x9h82p5fmv09wmnmyxfsnnj7gx-mime-ext.yazi-0-unstable-2026-08-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/n1f7ds2dd0d3f24w4qx596s5y6ccsza1-mime-ext.yazi-0-unstable-2026-08-07 \
  /nix/store/8h9cm6zprrch1lvbkdphj3gkrlnzp1hf-git.yazi-0-unstable-2026-08-12 \
  /nix/store/x9x88fnszabp33fk8v6nvsyx30344c45-yamb.yazi-0-unstable-2026-08-08 \
  /nix/store/b9jg9qwzplzdby85jj4axmza3s8400g2-split-tabs.yazi-0-unstable-2026-08-17 \
  /nix/store/rxrkmk8j089khdvk5ban517bcm5p1z3z-rich-preview.yazi-0-unstable-2026-08-07 \
  /nix/store/fimp86p0wrdkp3a4mpd0hlfr69g4qdq7-gvfs.yazi-0-unstable-2026-08-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pd5v96p53jvk3piiir1z8xpchr5578gg-rich-preview.yazi-0-unstable-2026-08-07 \
  /nix/store/93k5wbgssrhl9qx5adc8jbvymxc71akw-git.yazi-0-unstable-2026-08-12 \
  /nix/store/25r2mczahgq7npk4lcacxv2cm1v6hm3i-mime-ext.yazi-0-unstable-2026-08-07 \
  /nix/store/50hnl8x2dlhvbi64jz1lb0l4a641xhs9-yamb.yazi-0-unstable-2026-08-08 \
  /nix/store/vvkzi2jh3as9rjp3dr8ir9wgn1v6hpx7-mactag.yazi-0-unstable-2026-08-07 \
  /nix/store/sbqy000vp1larp8jy99nkbhwm93lbds2-split-tabs.yazi-0-unstable-2026-08-17
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.mime-ext
- yaziPlugins.rich-preview
- yaziPlugins.split-tabs
- yaziPlugins.yamb

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- yaziPlugins.git
- yaziPlugins.gvfs
- yaziPlugins.mime-ext
- yaziPlugins.rich-preview
- yaziPlugins.split-tabs
- yaziPlugins.yamb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- yaziPlugins.git
- yaziPlugins.mactag
- yaziPlugins.mime-ext
- yaziPlugins.rich-preview
- yaziPlugins.split-tabs
- yaziPlugins.yamb
