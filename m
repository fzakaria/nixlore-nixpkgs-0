From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.15.0 -> 17.16.0
Date: Tue, 17 Nov 2026 02:54:49 +0000
Message-ID: <589283.c6936594135@nixpkgs.nixlore.dev>
In-Reply-To: <589283@nixpkgs.nixlore.dev>
References: <589283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589283#issuecomment-6936594135
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589283`
Commit: [`fa21229d81837e19e39a33821643da1c9f082977`](https://github.com/NixOS/nixpkgs/commit/fa21229d81837e19e39a33821643da1c9f082977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa21229d81837e19e39a33821643da1c9f082977..pull/589283/head))
Merge: [`a969d72537b83dac39d71412d2e66d5af69ae101`](https://github.com/NixOS/nixpkgs/commit/a969d72537b83dac39d71412d2e66d5af69ae101)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/44005058809/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/29cymafvn666b44ykl02ijmdd4g6qbp7-topgrade-17.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3ri5s5zz0qrsnpi5pxyz1cqy0zzqqxl7-topgrade-17.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1mpczl6xqi6hhkp4ag8gfqd38zdjl3dq-topgrade-17.16.0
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
