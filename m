From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-03-25
Date: Wed, 25 Mar 2026 16:18:32 +0000
Message-ID: <503414.c4127921321@nixpkgs.nixlore.dev>
In-Reply-To: <503414@nixpkgs.nixlore.dev>
References: <503414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503414#issuecomment-4127921321
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503414`
Commit: [`e0a8f13e41b878d13cb548da91227b4701b63bcd`](https://github.com/NixOS/nixpkgs/commit/e0a8f13e41b878d13cb548da91227b4701b63bcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0a8f13e41b878d13cb548da91227b4701b63bcd..pull/503414/head))
Merge: [`1c7906535edbcbf3b65ae3590f221afa9a35d70e`](https://github.com/NixOS/nixpkgs/commit/1c7906535edbcbf3b65ae3590f221afa9a35d70e)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23551439228

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503414-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sa02zm5a3bxlgvnjyw99jmvq7l0cy45z-gvfs.yazi-25.5.31-unstable-2026-03-24 \
  /nix/store/9mhvdrgiv8vacb079h5fjq88g1q7vqbb-mediainfo.yazi-26.1.22-unstable-2026-03-24 \
  /nix/store/sif0qpr22lwacvg0g264lnzji1i325b8-starship.yazi-25.4.8-unstable-2026-03-22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503414-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/v27nl2h4k0n9mbqwsfg4q8wgqy0zn7w1-gvfs.yazi-25.5.31-unstable-2026-03-24 \
  /nix/store/1xdk21z6pgvbjcjy3yiky8yckcsjlk1h-mediainfo.yazi-26.1.22-unstable-2026-03-24 \
  /nix/store/j4ramw9lhwpwzdbnhfqiflv5jlrryy56-starship.yazi-25.4.8-unstable-2026-03-22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503414-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l752bld63005di9l343d9132y3apzb67-mediainfo.yazi-26.1.22-unstable-2026-03-24 \
  /nix/store/p204c97prz02zjc3sf3fhmd9ixcx0ny1-starship.yazi-25.4.8-unstable-2026-03-22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503414-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1yk9b7sy8p1rksa4b4sb787nb7ascbqm-mediainfo.yazi-26.1.22-unstable-2026-03-24 \
  /nix/store/47xj023yq09by6pqyiqd3jazggycm0d1-starship.yazi-25.4.8-unstable-2026-03-22
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.gvfs
- yaziPlugins.mediainfo
- yaziPlugins.starship

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.gvfs
- yaziPlugins.mediainfo
- yaziPlugins.starship

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.starship

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.mediainfo
- yaziPlugins.starship
