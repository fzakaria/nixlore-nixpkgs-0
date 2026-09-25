From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-09-24
Date: Fri, 25 Sep 2026 06:26:22 +0000
Message-ID: <566622.c5827916612@nixpkgs.nixlore.dev>
In-Reply-To: <566622@nixpkgs.nixlore.dev>
References: <566622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566622#issuecomment-5827916612
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566622`
Commit: [`57604bd7706fcd30c436b1a76d67db3bd1b00103`](https://github.com/NixOS/nixpkgs/commit/57604bd7706fcd30c436b1a76d67db3bd1b00103) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57604bd7706fcd30c436b1a76d67db3bd1b00103..pull/566622/head))
Merge: [`da2f1e3da8704f08b8c7416354128ddeab5666a9`](https://github.com/NixOS/nixpkgs/commit/da2f1e3da8704f08b8c7416354128ddeab5666a9)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/36102565603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vl2ac7w0xajm2hs56cqbq6b83qp9dcha-keep-preferences.yazi-0-unstable-2026-09-24 \
  /nix/store/l4lc5csnmllfrjaf97gwdjfbgm4alwjy-sshfs.yazi-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f9nwqailpbax7sdn8j6zpq98vxb93qd5-sshfs.yazi-2.1.1 \
  /nix/store/3mzw8gqc89dbnx3bdnl1qc6n3icxdn4y-keep-preferences.yazi-0-unstable-2026-09-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rpifc8amx4jam2zlp7hcmj3iv2k95hf5-keep-preferences.yazi-0-unstable-2026-09-24 \
  /nix/store/6h1m55yn6mjc8zmj746434rcygpdbwbk-sshfs.yazi-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.sshfs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.sshfs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.sshfs
