From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.7.0 -> 17.8.0
Date: Thu, 16 Jul 2026 14:54:13 +0000
Message-ID: <542600.c4993328303@nixpkgs.nixlore.dev>
In-Reply-To: <542600@nixpkgs.nixlore.dev>
References: <542600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542600#issuecomment-4993328303
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542600`
Commit: [`e8ddd49ea964d0f1c0caf400343985ebe771d4c1`](https://github.com/NixOS/nixpkgs/commit/e8ddd49ea964d0f1c0caf400343985ebe771d4c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8ddd49ea964d0f1c0caf400343985ebe771d4c1..pull/542600/head))
Merge: [`66458ab3f3d5bb363a9f794f12e621abe2348b96`](https://github.com/NixOS/nixpkgs/commit/66458ab3f3d5bb363a9f794f12e621abe2348b96)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29507950412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/r4chl784c8flwbh3260hgdqhqvs91jd0-topgrade-17.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/j9r0i44diak7cnckm6l82g19cisl0zwm-topgrade-17.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qzb90rgf4slzjv9dywicw27y5gl9hmj0-topgrade-17.8.0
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
