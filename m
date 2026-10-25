From: "harvii" <harvii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Sun, 25 Oct 2026 20:53:44 +0000
Message-ID: <578970.c6403128492@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6403128492
X-GitHub-Login: harvii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same error, I'm on i3+xfce, X11, Intel GPU, and *though I doubt this is relevant* downgraded Kernel to 6.18.56:
```
$ obsidian
2026-10-25 20:45:45 Loaded updated app /home/user/.config/obsidian/obsidian-1.14.5.asar
2026-10-25 20:45:45 Checking for update using Github
2026-10-25 20:45:45 Success.
2026-10-25 20:45:45 Latest version is 1.14.5
2026-10-25 20:45:45 App is up to date.
(node:8866) UnhandledPromiseRejectionWarning: TypeError: Cannot read properties of undefined (reading 'defineProperty')
    at ./lib/renderer/api/web-frame.ts (node:electron/js2c/renderer_init:2:11478)
    at __webpack_require__ (node:electron/js2c/renderer_init:2:33895)
    at loader (node:electron/js2c/renderer_init:2:10382)
    at Object.webFrame (node:electron/js2c/renderer_init:2:1056)
    at node:electron/js2c/renderer_init:2:19921
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:8866) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
(node:8866) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:8866) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
```
