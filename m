From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.24.1 -> 1.24.2
Date: Sat, 26 Jul 2025 10:12:07 +0000
Message-ID: <428562.r3057996706@nixpkgs.nixlore.dev>
In-Reply-To: <428562@nixpkgs.nixlore.dev>
References: <428562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428562#pullrequestreview-3057996706
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure why upstream does not provide GitHub releases for this tag.
It seems working on my NixOS.
```console
> nix run github:r-ryantm/nixpkgs/ddda942d70a53be0c177b36956ed48290dad04b7#shogihome
[2025-07-26T19:08:35.657] [INFO] app - start main process: linux /nix/store/mj864ja743hivhggqk5bj6i2q3dyk18h-electron-unwrapped-37.2.2/libexec/electron/electron 438049
[2025-07-26T19:08:35.658] [INFO] app - app: electron-shogi 1.24.2
[2025-07-26T19:08:35.658] [INFO] app - process argv: /nix/store/mj864ja743hivhggqk5bj6i2q3dyk18h-electron-unwrapped-37.2.2/libexec/electron/electron /nix/store/6ph1a0ha4aagp8fjpv2klj0nk9n4gyk3-shogihome-1.24.2/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2025-07-26T19:08:35.715] [INFO] app - on will-finish-launching
[2025-07-26T19:08:35.724] [INFO] app - create BrowserWindow
[2025-07-26T19:08:35.765] [INFO] app - load app URL
[2025-07-26T19:08:35.958] [INFO] app - start renderer process: APP_VERSION=1.24.2
[2025-07-26T19:08:36.009] [INFO] app - set language: ja
[2025-07-26T19:08:36.009] [INFO] app - mount app
```
https://github.com/user-attachments/assets/63c3829b-a807-4368-8b77-72661f372ad8

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428562`
Commit: `ddda942d70a53be0c177b36956ed48290dad04b7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---

I only tested on Linux. This package is broken on macOS and I sent a PR in https://github.com/NixOS/nixpkgs/pull/426292

Reviewed-by: kachick <kachick@users.noreply.github.com>
