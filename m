From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.24.2 -> 1.24.3
Date: Mon, 04 Aug 2025 03:32:09 +0000
Message-ID: <430813.r3082580180@nixpkgs.nixlore.dev>
In-Reply-To: <430813@nixpkgs.nixlore.dev>
References: <430813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430813#pullrequestreview-3082580180
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> uname -srm
Linux 6.12.39 x86_64

> nix run github:r-ryantm/nixpkgs/62d44f3e48df6f178685141db61a9696aeffed01#shogihome
[2025-08-04T12:26:39.124] [INFO] app - start main process: linux /nix/store/wgizmhdfxjbr8mlm9fmyg7prx4r8f616-electron-unwrapped-37.2.4/libexec/electron/electron 1555138
[2025-08-04T12:26:39.125] [INFO] app - app: electron-shogi 1.24.3
[2025-08-04T12:26:39.125] [INFO] app - process argv: /nix/store/wgizmhdfxjbr8mlm9fmyg7prx4r8f616-electron-unwrapped-37.2.4/libexec/electron/electron /nix/store/ycfiz6lahzfs0ad2nfaf3pczhgvzf7kb-shogihome-1.24.3/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2025-08-04T12:26:39.206] [INFO] app - on will-finish-launching
[2025-08-04T12:26:39.214] [INFO] app - create BrowserWindow
```
https://github.com/user-attachments/assets/72a96dd2-b43f-4096-bbfd-96f6774a1b62

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430813`
Commit: `62d44f3e48df6f178685141db61a9696aeffed01`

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
