From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix sandbox build and missing resources on darwin
Date: Fri, 18 Jul 2025 07:56:11 +0000
Message-ID: <426292.c3088101843@nixpkgs.nixlore.dev>
In-Reply-To: <426292@nixpkgs.nixlore.dev>
References: <426292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426292#issuecomment-3088101843
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426292`
Commit: `5d3749c1e2cf1f9e6a0200ff7c4b631f816f509e`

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

---

Also tested the GUI on x86_64-darwin
```console
> ./result/Applications/ShogiHome.app/Contents/MacOS/ShogiHome
[2025-07-18T16:54:22.757] [INFO] app - start main process: darwin /nix/store/nf6dx1ngks596v6zi2qxy0znshvs8nli-shogihome-1.24.1/Applications/ShogiHome.app/Contents/MacOS/ShogiHome 25387
[2025-07-18T16:54:22.759] [INFO] app - app: electron-shogi 1.24.1
[2025-07-18T16:54:22.759] [INFO] app - process argv: /nix/store/nf6dx1ngks596v6zi2qxy0znshvs8nli-shogihome-1.24.1/Applications/ShogiHome.app/Contents/MacOS/ShogiHome
[2025-07-18T16:54:22.833] [INFO] app - on will-finish-launching
[2025-07-18T16:54:22.917] [INFO] app - create BrowserWindow
[2025-07-18T16:54:23.050] [INFO] app - load app URL
[2025-07-18T16:54:23.397] [INFO] app - start renderer process: APP_VERSION=1.24.1
[2025-07-18T16:54:23.480] [INFO] app - set language: ja
[2025-07-18T16:54:23.482] [INFO] app - mount app
```
https://github.com/user-attachments/assets/0df6a8a0-51bd-46b7-b627-cda434d8c242
