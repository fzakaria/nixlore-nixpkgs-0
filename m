From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-06-19
Date: Sat, 20 Jun 2026 06:02:52 +0000
Message-ID: <533434.c4756668956@nixpkgs.nixlore.dev>
In-Reply-To: <533434@nixpkgs.nixlore.dev>
References: <533434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533434#issuecomment-4756668956
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533434`
Commit: [`a546e2812194a7ebb0e5a3ee4675933c8f608014`](https://github.com/NixOS/nixpkgs/commit/a546e2812194a7ebb0e5a3ee4675933c8f608014) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a546e2812194a7ebb0e5a3ee4675933c8f608014..pull/533434/head))
Merge: [`75f2e09173b602d61dbd91a25abe96404b2e5cbd`](https://github.com/NixOS/nixpkgs/commit/75f2e09173b602d61dbd91a25abe96404b2e5cbd)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27862234787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k49nqx26v19lng9igyq5qpp65cnacj0c-piper.yazi-0-unstable-2026-06-19 \
  /nix/store/mrnykvq2va3vf3f3lk5j2jf71wvqhsv9-vcs-files.yazi-0-unstable-2026-06-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5sq1n9wrnlkjwl95sy77clyas79r85aw-piper.yazi-0-unstable-2026-06-19 \
  /nix/store/rbbh3jpx1f6pj90y40a4cjky9yggxdpg-vcs-files.yazi-0-unstable-2026-06-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pbdjjl009qx4gbb2vza28fsrx17ivyv1-vcs-files.yazi-0-unstable-2026-06-18 \
  /nix/store/amr7dfsxh6ark94z4lnww5hk9p1gyd8m-piper.yazi-0-unstable-2026-06-19
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.piper
- yaziPlugins.vcs-files

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.piper
- yaziPlugins.vcs-files

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.piper
- yaziPlugins.vcs-files
