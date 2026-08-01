From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.28.0 -> 1.28.1
Date: Sat, 01 Aug 2026 08:36:19 +0000
Message-ID: <546337.r4834298791@nixpkgs.nixlore.dev>
In-Reply-To: <546337@nixpkgs.nixlore.dev>
References: <546337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546337#pullrequestreview-4834298791
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream has released 1.28.1 and 1.29.0.
I will merge 1.28.1 for now and wait for the 1.29.0 PR by nixpkgs-update.
```console
> /nix/store/pj2y6zy19sm45i3k5i1a4f15xhh7zryz-shogihome-1.28.1/bin/shogihome
[2026-08-01T17:33:46.762] [INFO] app - start main process: linux /nix/store/4q7kpb1wjsh1wj4awx8j55w9kc8ilzil-electron-unwrapped-42.5.1/libexec/electron/electron 234353
[2026-08-01T17:33:46.763] [INFO] app - app: electron-shogi 1.28.1
[2026-08-01T17:33:46.763] [INFO] app - process argv: /nix/store/4q7kpb1wjsh1wj4awx8j55w9kc8ilzil-electron-unwrapped-42.5.1/libexec/electron/electron /nix/store/pj2y6zy19sm45i3k5i1a4f15xhh7zryz-shogihome-1.28.1/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-08-01T17:33:46.984] [INFO] app - on will-finish-launching
[2026-08-01T17:33:47.010] [INFO] app - create BrowserWindow
[2026-08-01T17:33:47.112] [INFO] app - load app URL
[2026-08-01T17:33:47.605] [INFO] app - start renderer process: APP_VERSION=1.28.1
[2026-08-01T17:33:47.647] [INFO] app - set language: ja
[2026-08-01T17:33:47.669] [INFO] app - mount app
(node:234353) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `electron --trace-deprecation ...` to show where the warning was created)
[2026-08-01T17:33:48.062] [INFO] app - new latest version released: 1.29.0
[2026-08-01T17:33:52.393] [INFO] usi - sid=1: launch: /nix/store/x9hbgaq7kfppzdw1a6ph289kr8r8scvj-hcpu_shogi-20230224/bin/hcpu_shogi
[2026-08-01T17:33:52.452] [INFO] usi - sid=1: > usi
[2026-08-01T17:33:52.587] [INFO] usi - sid=1: < id name HCPU_SHOGI_20230224
[2026-08-01T17:33:52.587] [INFO] usi - sid=1: < id author Tadao Yamaoka
...
```
https://github.com/user-attachments/assets/7664d243-0c5f-49b6-9968-fac999afca07

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546337`
Commit: `afcf24882de58fbc28111b71c13d5a5ae5deeccf`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin` (`sandbox=false`)

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
