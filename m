From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.25.0 -> 1.25.1
Date: Thu, 23 Oct 2025 17:31:34 +0000
Message-ID: <454967.r3371475718@nixpkgs.nixlore.dev>
In-Reply-To: <454967@nixpkgs.nixlore.dev>
References: <454967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454967#pullrequestreview-3371475718
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked on NixOS.
```console
> /nix/store/8nfcp1qsxqhriwsi5549f7x4zivlmicp-shogihome-1.25.1/bin/shogihome
[2025-10-24T02:16:03.867] [INFO] app - start main process: linux /nix/store/16rz0qg10hhn41qy4w2m8863qm28yx18-electron-unwrapped-37.6.1/libexec/electron/electron 788270
[2025-10-24T02:16:03.868] [INFO] app - app: electron-shogi 1.25.1
[2025-10-24T02:16:03.868] [INFO] app - process argv: /nix/store/16rz0qg10hhn41qy4w2m8863qm28yx18-electron-unwrapped-37.6.1/libexec/electron/electron /nix/store/8nfcp1qsxqhriwsi5549f7x4zivlmicp-shogihome-1.25.1/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2025-10-24T02:16:03.944] [INFO] app - on will-finish-launching
[2025-10-24T02:16:03.953] [INFO] app - create BrowserWindow
[2025-10-24T02:16:04.005] [INFO] app - load app URL
[2025-10-24T02:16:04.202] [INFO] app - start renderer process: APP_VERSION=1.25.1
[2025-10-24T02:16:04.220] [INFO] app - set language: ja
[2025-10-24T02:16:04.223] [INFO] app - mount app
```
https://github.com/user-attachments/assets/21652da2-852a-4937-b2e8-4f3e1d4bc67f

However, failed on aarch64-darwin.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454967`
Commit: `742b1d432c3659a0cb76d1ba316cb724b0f32977`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- shogihome
```console
> hydra-check shogihome --arch aarch64-darwin
Build Status for shogihome.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/shogihome.aarch64-darwin
✔              shogihome-1.25.0  2025-10-22  https://hydra.nixos.org/build/310743149
✔              shogihome-1.25.0  2025-10-11  https://hydra.nixos.org/build/310019735
✔              shogihome-1.25.0  2025-10-07  https://hydra.nixos.org/build/309178404
✔              shogihome-1.25.0  2025-10-01  https://hydra.nixos.org/build/308579020
✔              shogihome-1.25.0  2025-09-24  https://hydra.nixos.org/build/308242104
✔              shogihome-1.25.0  2025-09-12  https://hydra.nixos.org/build/307546710
✔              shogihome-1.24.3  2025-09-11  https://hydra.nixos.org/build/307292327
✔              shogihome-1.24.3  2025-09-04  https://hydra.nixos.org/build/306636447
✔              shogihome-1.24.3  2025-08-23  https://hydra.nixos.org/build/305953751
⏹ (Cancelled)  shogihome-1.24.3  2025-08-23  https://hydra.nixos.org/build/305536849
```
