From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins: update on 2026-07-23
Date: Fri, 24 Jul 2026 02:12:25 +0000
Message-ID: <544999.c5065467801@nixpkgs.nixlore.dev>
In-Reply-To: <544999@nixpkgs.nixlore.dev>
References: <544999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544999#issuecomment-5065467801
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544999`
Commit: [`a718e78415ed423a50b2399adc88b79252454684`](https://github.com/NixOS/nixpkgs/commit/a718e78415ed423a50b2399adc88b79252454684) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a718e78415ed423a50b2399adc88b79252454684..pull/544999/head))
Merge: [`1dc5f3c9a2ed5c9fdd36592f3e027cc4642971ae`](https://github.com/NixOS/nixpkgs/commit/1dc5f3c9a2ed5c9fdd36592f3e027cc4642971ae)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/30060816064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/sd33z4hga8z892227g102lsjy7dplaf0-diff.yazi-0-unstable-2026-07-22 \
  /nix/store/5dc9i2x7isv5hs7gs74z94v82793nw56-gvfs.yazi-0-unstable-2026-07-23 \
  /nix/store/cln6pccnrc42q182inx39jmk6pg0a1ii-restore.yazi-0-unstable-2026-07-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5l3ylh8ds74f2brd4sfxx1zaj50d6w7y-diff.yazi-0-unstable-2026-07-22 \
  /nix/store/nabx5vhl4495crdcaxyv06z0v06cz08a-gvfs.yazi-0-unstable-2026-07-23 \
  /nix/store/misy45k3s4n5xk715288dr2jry7snsmv-restore.yazi-0-unstable-2026-07-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/21vrvpc79qy1iy7pckjwlhsm1dgy7sad-restore.yazi-0-unstable-2026-07-22 \
  /nix/store/f85na2iim91w42mdk9pl6bb7chk6pqiz-diff.yazi-0-unstable-2026-07-22
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.diff
- yaziPlugins.gvfs
- yaziPlugins.restore

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- yaziPlugins.diff
- yaziPlugins.gvfs
- yaziPlugins.restore

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.diff
- yaziPlugins.restore
