From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] shogihome: unpin electron version
Date: Fri, 23 Oct 2026 02:08:30 +0000
Message-ID: <577589.r5623108420@nixpkgs.nixlore.dev>
In-Reply-To: <577589@nixpkgs.nixlore.dev>
References: <577589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577589#pullrequestreview-5623108420
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> gh pr checkout 577589 --repo NixOS/nixpkgs
> nix run .#shogihome
[2026-10-23T11:06:03.523] [INFO] app - start main process: linux /nix/store/8gsgdkzb5w06yqi1qw1dpfxdqdliziqv-electron-unwrapped-43.7.11/libexec/electron/electron 630135
[2026-10-23T11:06:03.524] [INFO] app - app: electron-shogi 1.29.1
[2026-10-23T11:06:03.524] [INFO] app - process argv: /nix/store/8gsgdkzb5w06yqi1qw1dpfxdqdliziqv-electron-unwrapped-43.7.11/libexec/electron/electron /nix/store/gllxxs8h7w82zc2x2bqwpgsx51j3d0jn-shogihome-1.29.1/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-10-23T11:06:03.626] [INFO] app - on will-finish-launching
[2026-10-23T11:06:03.633] [INFO] app - create BrowserWindow
[2026-10-23T11:06:03.693] [INFO] app - load app URL
[2026-10-23T11:06:04.222] [INFO] app - start renderer process: APP_VERSION=1.29.1
[2026-10-23T11:06:04.262] [INFO] app - set language: ja
[2026-10-23T11:06:04.283] [INFO] app - mount app
```
https://github.com/user-attachments/assets/308e86be-6a06-4295-a3d8-619705e048c4

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577589`
Commit: `8595018be6415cbe12be62e3acd124cedec14a41`

---
### `x86_64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=true)

  ❌ 1 package failed to build:

- shogihome

---

shogihome
<pre>  • executing @electron/rebuild  electronVersion=43.7.11 arch=arm64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-7057-2750158771/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=43.7.11 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-7057-2750158771/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-7057-2750158771/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=npm searchDir=/nix/var/nix/builds/nix-7057-2750158771/source
  • duplicate dependency references  dependencies=[&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;token-types@6.1.2&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;image-q@4.0.0&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-bmp@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/js-tiff@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-hash@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;vue@3.5.38&quot;,&quot;@babel/parser@7.29.7&quot;,&quot;@vue/compiler-core@3.5.38&quot;,&quot;@vue/compiler-dom@3.5.38&quot;,&quot;@vue/compiler-dom@3.5.38&quot;,&quot;@vue/reactivity@3.5.38&quot;,&quot;@vue/compiler-ssr@3.5.38&quot;,&quot;vue@3.5.38&quot;]
  ⨯ getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com
    at ClientRequest.&lt;anonymous&gt; (/nix/var/nix/builds/nix-7057-2750158771/source/node_modules/got/dist/source/core/index.js:970:111)
    at ClientRequest.wrapper (node:events:639:12)
    at ClientRequest.emit (node:events:526:24)
    at ClientRequest.origin.emit (/nix/var/nix/builds/nix-7057-2750158771/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
    at emitErrorEvent (node:_http_client:114:11)
    at TLSSocket.socketErrorListener (node:_http_client:766:5)
    at TLSSocket.emit (node:events:514:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)</pre>

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
