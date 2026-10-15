From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.29.0 -> 1.29.1
Date: Thu, 15 Oct 2026 07:41:43 +0000
Message-ID: <574285.r5529739358@nixpkgs.nixlore.dev>
In-Reply-To: <574285@nixpkgs.nixlore.dev>
References: <574285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574285#pullrequestreview-5529739358
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> /nix/store/gxjz4b2visifgm5zp5y7dj7d8j4daqdv-shogihome-1.29.1/bin/shogihome
[2026-10-15T16:39:38.235] [INFO] app - start main process: linux /nix/store/8pw89nvvxrnhf43bbimz1389dp6bnysp-electron-unwrapped-42.11.10/libexec/electron/electron 1325997
[2026-10-15T16:39:38.236] [INFO] app - app: electron-shogi 1.29.1
[2026-10-15T16:39:38.236] [INFO] app - process argv: /nix/store/8pw89nvvxrnhf43bbimz1389dp6bnysp-electron-unwrapped-42.11.10/libexec/electron/electron /nix/store/gxjz4b2visifgm5zp5y7dj7d8j4daqdv-shogihome-1.29.1/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-10-15T16:39:38.420] [INFO] app - on will-finish-launching
[2026-10-15T16:39:38.445] [INFO] app - create BrowserWindow
[2026-10-15T16:39:38.549] [INFO] app - load app URL
[2026-10-15T16:39:38.945] [INFO] app - start renderer process: APP_VERSION=1.29.1
[2026-10-15T16:39:38.994] [INFO] app - set language: ja
[2026-10-15T16:39:39.021] [INFO] app - mount app
(node:1325997) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `electron --trace-deprecation ...` to show where the warning was created)
```
https://github.com/user-attachments/assets/85181f81-3a10-4f77-ab24-a7beb42b3610

Reviewed-by: kachick <kachick@users.noreply.github.com>
