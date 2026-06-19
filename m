From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacman: 7.0.0 -> 7.1.0, paru: 2.1.0 -> 2.1.0-unstable-2026-01-09
Date: Fri, 19 Jun 2026 12:20:33 +0000
Message-ID: <457569.c4751505935@nixpkgs.nixlore.dev>
In-Reply-To: <457569@nixpkgs.nixlore.dev>
References: <457569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457569#issuecomment-4751505935
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 457569`
Commit: [`b40b7cf8ea8afc72fc343ae1206bb7fcd8a73cb9`](https://github.com/NixOS/nixpkgs/commit/b40b7cf8ea8afc72fc343ae1206bb7fcd8a73cb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b40b7cf8ea8afc72fc343ae1206bb7fcd8a73cb9..pull/457569/head))
Merge: [`768e160bb10738786267ee28d1d2ecdfd3999557`](https://github.com/NixOS/nixpkgs/commit/768e160bb10738786267ee28d1d2ecdfd3999557)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27824986894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xyaxgf722lfgcdcn5f9xmckyp52919m8-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/q8sv38hbk6j5zcjawsn8ppk26wvybnm5-yay-12.5.7 \
  /nix/store/jas8znckl9f6bvmyndn9z84wfxic5acl-pacman-7.1.0 \
  /nix/store/41q1dbvjmsw4wi955xwh3d4jy0p775aj-arch-install-scripts-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/hnhxmzi7v9qnvsnz2xxjqdsl7hv2s1ra-pacman-7.1.0 \
  /nix/store/p8v7cmf3b52pl5agidwy0lm328ib07jr-yay-12.5.7 \
  /nix/store/wl9c9c0jyazccgw0g8fvvjlg57pqbysk-paru-2.1.0-unstable-2026-01-09 \
  /nix/store/f4vzz7fyyxblm3vipql8rljvbd520qd2-arch-install-scripts-31
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- arch-install-scripts
- pacman
- paru
- yay

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- arch-install-scripts
- pacman
- paru
- yay

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
