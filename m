From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: 0.13.0-unstable-2026-10-01 -> 0.14.0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 05:16:45 +0000
Message-ID: <593594.c7210500810@nixpkgs.nixlore.dev>
In-Reply-To: <593594@nixpkgs.nixlore.dev>
References: <593594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593594#issuecomment-7210500810
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593594`
Commit: [`cd1723f1c244a9317931d401bd9d473e0a6a434f`](https://github.com/NixOS/nixpkgs/commit/cd1723f1c244a9317931d401bd9d473e0a6a434f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd1723f1c244a9317931d401bd9d473e0a6a434f..pull/593594/head))
Merge: [`b733367d80c3d03bcfb17fab0887627f71044a5d`](https://github.com/NixOS/nixpkgs/commit/b733367d80c3d03bcfb17fab0887627f71044a5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944441179/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5i5brhphpk79q77zq80jcp9wnj59f8i-klipper-firmware-mcu-0.14.0-unstable-2026-11-24 \
  /nix/store/fkbq0n19vmfx2mjz4jwj69ydy0yndcyc-klipper-flash-mcu \
  /nix/store/x8lb9dn8xsp3jw4zmr3ax26cgqwbnp07-klipper-0.14.0-unstable-2026-11-24 \
  /nix/store/6c9mvlrjbb277xyyiakhhjk5q7b49k76-klipper-genconf
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8cs2ma1048wsmwab9rpmjcyvsnnynd1-klipper-genconf \
  /nix/store/475ghc1ymx0yr7f7jp1y9vw72bcfxn4k-klipper-flash-mcu \
  /nix/store/g5x26957kxrdqsms0172hf075l41rk4b-klipper-0.14.0-unstable-2026-11-24 \
  /nix/store/am28swbavxf4gy2g1332d0rv48sbxi81-klipper-firmware-mcu-0.14.0-unstable-2026-11-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01fdasq96r88r49nvx3g2zxsshhsn65q-klipper-genconf
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- klipper
- klipper-genconf
- klipper-firmware
- klipper-flash

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- klipper
- klipper-genconf
- klipper-firmware
- klipper-flash

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- klipper-genconf
