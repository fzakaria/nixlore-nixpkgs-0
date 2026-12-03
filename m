From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunarr: 1.1.1 -> 1.2.1
Date: Thu, 03 Dec 2026 19:49:03 +0000
Message-ID: <595197.c7390279294@nixpkgs.nixlore.dev>
In-Reply-To: <595197@nixpkgs.nixlore.dev>
References: <595197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595197#issuecomment-7390279294
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595197`
Commit: [`017804ae5e5022c4ad919d0526860ddfef96cc1d`](https://github.com/NixOS/nixpkgs/commit/017804ae5e5022c4ad919d0526860ddfef96cc1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/017804ae5e5022c4ad919d0526860ddfef96cc1d..pull/595197/head))
Merge: [`afecaead3f56325cc26daee75894360abbc8d203`](https://github.com/NixOS/nixpkgs/commit/afecaead3f56325cc26daee75894360abbc8d203)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/47183764678/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/axdfjw4jnd363mrmzgrip1s096p6nh8h-cbconvert-1.2.0 \
  /nix/store/arhis5r6iaxaqnkhx2pb9fv4kli5d5va-libunarr-1.2.1 \
  /nix/store/mhflb0q60gfc5xjsyhpwyv28yjkp0s9h-cbconvert-gui-1.2.0 \
  /nix/store/d6415ydrp5yxc37dn7sxc90bbag6cipz-yacreader-10.4.0 \
  /nix/store/p0nms3488zd9nwar80yib829kmphv2cb-opencpn-5.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/dkg3pmsp348m9a0mq6sj08g1waf3239q-yacreader-10.4.0 \
  /nix/store/qy8kq80hbjnkf9y57nrj0h8ifvqppdgc-cbconvert-gui-1.2.0 \
  /nix/store/ck4q8pm08w29nv3cynrfk5cy9s5l00zi-opencpn-5.14.2 \
  /nix/store/pw55dsysflasnkyv7zavdlwacwrpvay9-libunarr-1.2.1 \
  /nix/store/8i8grhf9x87zxjgxc0w4fxn9i4wmjc7k-cbconvert-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/26kbv9zvi890fl0151rlasirkvl16ras-opencpn-5.14.2 \
  /nix/store/fhip1c44y98h6525kp54cp1lhi7ljrfg-yacreader-10.4.0 \
  /nix/store/n5wqzc67l6145df655d694fk3hkhqjp0-libunarr-1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- libunarr
- cbconvert
- cbconvert-gui
- yacreader
- opencpn

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- libunarr
- cbconvert
- cbconvert-gui
- yacreader
- opencpn

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- libunarr
- opencpn
- yacreader
