From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.26.1 -> 1.27.0
Date: Thu, 19 Mar 2026 09:47:33 +0000
Message-ID: <501260.r3973942447@nixpkgs.nixlore.dev>
In-Reply-To: <501260@nixpkgs.nixlore.dev>
References: <501260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501260#pullrequestreview-3973942447
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/user-attachments/assets/138d9030-aaa7-45f1-9927-ea7991300c51
```console
> nix run github:r-ryantm/nixpkgs/4738d72af29bc9962e32dfe926362913b18085d0#shogihome
[2026-03-19T18:45:45.227] [INFO] app - start main process: linux /nix/store/z6m845n0rhmmsvcqjg2ja4wn4rifiwxm-electron-unwrapped-40.8.2/libexec/electron/electron 889265
[2026-03-19T18:45:45.227] [INFO] app - app: electron-shogi 1.27.0
[2026-03-19T18:45:45.228] [INFO] app - process argv: /nix/store/z6m845n0rhmmsvcqjg2ja4wn4rifiwxm-electron-unwrapped-40.8.2/libexec/electron/electron /nix/store/lnjj7dg4jls74xhiwpyzii7zy3199nrf-shogihome-1.27.0/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-03-19T18:45:45.304] [INFO] app - on will-finish-launching
[2026-03-19T18:45:45.312] [INFO] app - create BrowserWindow
[2026-03-19T18:45:45.354] [INFO] app - load app URL
[889265:0319/184545.386332:ERROR:dbus/object_proxy.cc:573] Failed to call method: org.freedesktop.systemd1.Manager.StartTransientUnit: object_path= /org/freedesktop/systemd1: org.freedesktop.systemd1.UnitExists: Unit app-org.chromium.Chromium-889265.scope was already loaded or has a fragment file.
[2026-03-19T18:45:45.599] [INFO] app - start renderer process: APP_VERSION=1.27.0
[2026-03-19T18:45:45.646] [INFO] app - set language: ja
[2026-03-19T18:45:45.648] [INFO] app - mount app
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501260`
Commit: `4738d72af29bc9962e32dfe926362913b18085d0`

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

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
