From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.12.3 -> 17.14.1
Date: Sat, 24 Oct 2026 05:16:49 +0000
Message-ID: <578164.c6380279935@nixpkgs.nixlore.dev>
In-Reply-To: <578164@nixpkgs.nixlore.dev>
References: <578164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578164#issuecomment-6380279935
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 578164`
Commit: [`88385919caaf5649f77d692364619002a171cd48`](https://github.com/NixOS/nixpkgs/commit/88385919caaf5649f77d692364619002a171cd48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88385919caaf5649f77d692364619002a171cd48..pull/578164/head))
Merge: [`280edfc415788325d8b6fe6f2b744879fa7f5d9d`](https://github.com/NixOS/nixpkgs/commit/280edfc415788325d8b6fe6f2b744879fa7f5d9d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/40065050144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mlz9556agrpfs9rflphpw67amz4x0p2h-topgrade-17.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ynmk3x9zb9z9mjq9zyrslc6igyrwch20-topgrade-17.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qmhbx6jpc0qx6ywyzm10k5vq8fmz2kzq-topgrade-17.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
