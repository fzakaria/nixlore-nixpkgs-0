From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-09-03
Date: Thu, 03 Sep 2026 14:10:05 +0000
Message-ID: <559469.c5527052952@nixpkgs.nixlore.dev>
In-Reply-To: <559469@nixpkgs.nixlore.dev>
References: <559469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559469#issuecomment-5527052952
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559469`
Commit: [`dfd59fe666933c2512859f27b3c53c5715a6dfa6`](https://github.com/NixOS/nixpkgs/commit/dfd59fe666933c2512859f27b3c53c5715a6dfa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfd59fe666933c2512859f27b3c53c5715a6dfa6..pull/559469/head))
Merge: [`cb5c8a213f84e5132882be6a9f92cd989a9ac7b9`](https://github.com/NixOS/nixpkgs/commit/cb5c8a213f84e5132882be6a9f92cd989a9ac7b9)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/33764858546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/j98b6a35wjycbzbps942smn69z3p2rc5-yafg.yazi-0-unstable-2026-09-01 \
  /nix/store/csyd2rcw3hlc7nx0fkpnp50ncm6a427a-mediainfo.yazi-0-unstable-2026-08-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qzcsq87hw0h2zcb7xaq5kgp2yc6vhi2g-mediainfo.yazi-0-unstable-2026-08-31 \
  /nix/store/9p74377x982w0imnsp86y1p8fdxbs6zp-yafg.yazi-0-unstable-2026-09-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/0smalph4wx7r2w0qdd7w5mw79cyn0vpk-yafg.yazi-0-unstable-2026-09-01 \
  /nix/store/3sz82bv9bd9ygza4g3dayhqlwddigapn-mediainfo.yazi-0-unstable-2026-08-31
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.yafg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.yafg

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.yafg
