From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins: update on 2026-06-04
Date: Fri, 05 Jun 2026 02:55:11 +0000
Message-ID: <528001.c4627693703@nixpkgs.nixlore.dev>
In-Reply-To: <528001@nixpkgs.nixlore.dev>
References: <528001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528001#issuecomment-4627693703
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528001`
Commit: [`920524ca250d5c169d7f4ef8a42d0086d426ed56`](https://github.com/NixOS/nixpkgs/commit/920524ca250d5c169d7f4ef8a42d0086d426ed56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/920524ca250d5c169d7f4ef8a42d0086d426ed56..pull/528001/head))
Merge: [`9a2abd95ba0b8456d5a4a63bf6efacae36f3b984`](https://github.com/NixOS/nixpkgs/commit/9a2abd95ba0b8456d5a4a63bf6efacae36f3b984)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26992378080

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528001-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cmvdx95hdnnz4lc7qm3xi6kqrw4ziqq0-close-and-restore-tab.yazi-0-unstable-2026-05-30 \
  /nix/store/z8j79p3fjxg9a0nwim2s8k47502188qp-mediainfo.yazi-0-unstable-2026-06-03 \
  /nix/store/yjq2hcg7yc79aksc5xm67cwyfrgwn8s1-projects.yazi-0-unstable-2026-05-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528001-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/q1gqll02ryh2320c7kn0piy9vnjnycri-close-and-restore-tab.yazi-0-unstable-2026-05-30 \
  /nix/store/vglvlf9ar1y7f3njngbjy4izycg8c8rj-mediainfo.yazi-0-unstable-2026-06-03 \
  /nix/store/4rv8vwibbbw8nm0f8n430xkvwl1ncp57-projects.yazi-0-unstable-2026-05-30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528001-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5n1xvy50zj5aq40a3vsamgklz3kdnfy7-close-and-restore-tab.yazi-0-unstable-2026-05-30 \
  /nix/store/v0f642x6g65nmi5jbkppmzjwnxmd1ljz-mediainfo.yazi-0-unstable-2026-06-03 \
  /nix/store/f9s90vmp3f1y1fwq2n4yplj73457xzix-projects.yazi-0-unstable-2026-05-30
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.close-and-restore-tab
- yaziPlugins.mediainfo
- yaziPlugins.projects

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.close-and-restore-tab
- yaziPlugins.mediainfo
- yaziPlugins.projects

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- yaziPlugins.close-and-restore-tab
- yaziPlugins.mediainfo
- yaziPlugins.projects
