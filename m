From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: init at 1.0.0
Date: Sun, 04 Oct 2026 19:14:41 +0000
Message-ID: <561411.c5983457110@nixpkgs.nixlore.dev>
In-Reply-To: <561411@nixpkgs.nixlore.dev>
References: <561411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561411#issuecomment-5983457110
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 561411`
Commit: [`01180916d826b704cca6dd5698cabc6c5d0a8d5b`](https://github.com/NixOS/nixpkgs/commit/01180916d826b704cca6dd5698cabc6c5d0a8d5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01180916d826b704cca6dd5698cabc6c5d0a8d5b..pull/561411/head))
Merge: [`9bde4c8dab9a6993a60b71fe2485f5a637eafcb2`](https://github.com/NixOS/nixpkgs/commit/9bde4c8dab9a6993a60b71fe2485f5a637eafcb2)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/37225622025/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mif4vn0c78533v3v7r2cgj2a78l2626w-kache-0.28.1-shims \
  /nix/store/hqglmavyxrpqm8v044v0shwq9b2accpi-kache-0.28.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a2r375qjvlcs7isvn9g1x3n2f1dfg6a0-kache-0.28.1-shims \
  /nix/store/v7jkx2wdsddxh2hly8wky28gc3db4nr6-kache-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yhk35spgyqhrxhcjd38b77xrqan406rf-kache-0.28.1-shims \
  /nix/store/q4yv7wz3d5jy4x8kc5kvlpnbmrb9lwak-kache-0.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kache

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kache
