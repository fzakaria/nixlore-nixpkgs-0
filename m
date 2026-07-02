From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.3 -> 1.28.0
Date: Thu, 02 Jul 2026 17:25:11 +0000
Message-ID: <537159.r4619827984@nixpkgs.nixlore.dev>
In-Reply-To: <537159@nixpkgs.nixlore.dev>
References: <537159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537159#pullrequestreview-4619827984
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Darwin requires https://github.com/NixOS/nixpkgs/pull/537878

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537159`
Commit: `97406dc5373b654f35b61ae719edf1ecd6385fd6`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- shogihome

---

shogihome
<pre>  • executing @electron/rebuild  electronVersion=42.5.1 arch=arm64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-4880-230346888/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=42.5.1 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-4880-230346888/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-4880-230346888/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=npm searchDir=/nix/var/nix/builds/nix-4880-230346888/source
  • duplicate dependency references  dependencies=[&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;token-types@6.1.2&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;image-q@4.0.0&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-bmp@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/js-tiff@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/js-jpeg@1.6.1&quot;,&quot;@jimp/js-png@1.6.1&quot;,&quot;@jimp/plugin-blit@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-crop@1.6.1&quot;,&quot;@jimp/plugin-resize@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/core@1.6.1&quot;,&quot;@jimp/plugin-color@1.6.1&quot;,&quot;@jimp/plugin-hash@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;@jimp/utils@1.6.1&quot;,&quot;@jimp/types@1.6.1&quot;,&quot;debug@4.4.3&quot;,&quot;vue@3.5.38&quot;,&quot;@babel/parser@7.29.7&quot;,&quot;@vue/compiler-core@3.5.38&quot;,&quot;@vue/compiler-dom@3.5.38&quot;,&quot;@vue/compiler-dom@3.5.38&quot;,&quot;@vue/reactivity@3.5.38&quot;,&quot;@vue/compiler-ssr@3.5.38&quot;,&quot;vue@3.5.38&quot;]
  ⨯ getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com
    at ClientRequest.&lt;anonymous&gt; (/nix/var/nix/builds/nix-4880-230346888/source/node_modules/got/dist/source/core/index.js:970:111)
    at Object.onceWrapper (node:events:631:26)
    at ClientRequest.emit (node:events:521:24)
    at ClientRequest.origin.emit (/nix/var/nix/builds/nix-4880-230346888/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
    at emitErrorEvent (node:_http_client:109:11)
    at TLSSocket.socketErrorListener (node:_http_client:593:5)
    at TLSSocket.emit (node:events:509:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)</pre>
