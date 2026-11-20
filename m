From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.29.1 -> 1.30.0
Date: Fri, 20 Nov 2026 08:45:19 +0000
Message-ID: <590761.r5989790586@nixpkgs.nixlore.dev>
In-Reply-To: <590761@nixpkgs.nixlore.dev>
References: <590761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590761#pullrequestreview-5989790586
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/user-attachments/assets/4a16c74b-9d91-4ef1-93c2-815e2ce78871

Upstream 1.3.0 uses electron 44, but we unpinned it. https://github.com/sunfish-shogi/shogihome/blob/v1.30.0/package.json#L97 ref: https://github.com/NixOS/nixpkgs/pull/576803
```console
> tree /nix/store/03gwbqq5cc8kb2dj7725xl7f5pxicc26-shogihome-1.30.0
/nix/store/03gwbqq5cc8kb2dj7725xl7f5pxicc26-shogihome-1.30.0
├── bin
│   └── shogihome
└── share
    ├── applications
    │   └── shogihome.desktop
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── apps
    │               └── shogihome.svg
    └── lib
        └── shogihome
            ├── locales
            │   ├── en-US.pak
            │   └── ja.pak
            ├── resources
            │   ├── app.asar
            │   └── default_app.asar
            └── resources.pak

12 directories, 8 files

> /nix/store/03gwbqq5cc8kb2dj7725xl7f5pxicc26-shogihome-1.30.0/bin/shogihome
[2026-11-20T17:39:59.862] [INFO] app - start main process: linux /nix/store/nkw7vph3m4g211lnsnybfyrrlac3h1kg-electron-unwrapped-45.3.4/libexec/electron/electron 334630
[2026-11-20T17:39:59.862] [INFO] app - app: electron-shogi 1.30.0
[2026-11-20T17:39:59.863] [INFO] app - process argv: /nix/store/nkw7vph3m4g211lnsnybfyrrlac3h1kg-electron-unwrapped-45.3.4/libexec/electron/electron /nix/store/03gwbqq5cc8kb2dj7725xl7f5pxicc26-shogihome-1.30.0/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-11-20T17:39:59.949] [INFO] app - on will-finish-launching
[2026-11-20T17:39:59.962] [INFO] app - create BrowserWindow
[2026-11-20T17:40:00.012] [INFO] app - load app URL
[2026-11-20T17:40:00.263] [INFO] app - start renderer process: APP_VERSION=1.30.0
[2026-11-20T17:40:00.361] [INFO] app - set language: ja
[2026-11-20T17:40:00.362] [INFO] app - mount app
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590761`
Commit: `14eee1c3df66d31877369634a7db485f664f318f`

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
<pre>  • executing @electron/rebuild  electronVersion=45.3.4 arch=arm64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-7693-2016281378/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=45.3.4 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-7693-2016281378/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-7693-2016281378/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=npm searchDir=/nix/var/nix/builds/nix-7693-2016281378/source
  • duplicate dependency references  dependencies=[&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;token-types@6.1.2&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;image-q@4.0.0&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-bmp@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/js-tiff@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-hash@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;vue@3.5.44&quot;,&quot;@babel/parser@7.29.9&quot;,&quot;@vue/compiler-core@3.5.44&quot;,&quot;@vue/compiler-dom@3.5.44&quot;,&quot;@vue/compiler-dom@3.5.44&quot;,&quot;@vue/reactivity@3.5.44&quot;,&quot;@vue/compiler-ssr@3.5.44&quot;,&quot;@vue/runtime-dom@3.5.44&quot;]
  ⨯ getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com
    at ClientRequest.&lt;anonymous&gt; (/nix/var/nix/builds/nix-7693-2016281378/source/node_modules/got/dist/source/core/index.js:970:111)
    at ClientRequest.wrapper (node:events:639:12)
    at ClientRequest.emit (node:events:526:24)
    at ClientRequest.origin.emit (/nix/var/nix/builds/nix-7693-2016281378/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
    at emitErrorEvent (node:_http_client:114:11)
    at TLSSocket.socketErrorListener (node:_http_client:774:5)
    at TLSSocket.emit (node:events:514:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)</pre>

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- shogihome

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/44700238907) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>
