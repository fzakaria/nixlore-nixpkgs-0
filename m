From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.11.1 -> 2.12.0
Date: Sat, 20 Jun 2026 14:31:30 +0000
Message-ID: <533503.c4758505383@nixpkgs.nixlore.dev>
In-Reply-To: <533503@nixpkgs.nixlore.dev>
References: <533503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533503#issuecomment-4758505383
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533503`
Commit: `2757fd5cfac4958d87e425c8fa6087e0d5e8d4dc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- teams-for-linux

---

teams-for-linux
<pre>  • packaging       platform=darwin arch=arm64 electron=41.7.2 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=/nix/var/nix/builds/nix-23221-4166458257/tmp.4RXyRW3rWF
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-23221-4166458257/tmp.4RXyRW3rWF/Electron.app destination=/nix/var/nix/builds/nix-23221-4166458257/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=npm searchDir=/nix/var/nix/builds/nix-23221-4166458257/source
  • duplicate dependency references  dependencies=[&quot;type-fest@5.4.3&quot;,&quot;debug@4.4.3&quot;,&quot;@types/node@24.12.0&quot;,&quot;string_decoder@1.3.0&quot;,&quot;@types/readable-stream@4.0.23&quot;,&quot;readable-stream@4.7.0&quot;,&quot;debug@4.4.3&quot;,&quot;debug@4.4.3&quot;,&quot;fast-unique-numbers@9.0.25&quot;,&quot;worker-factory@7.0.47&quot;,&quot;worker-timers-worker@9.0.12&quot;,&quot;fast-unique-numbers@9.0.25&quot;,&quot;strip-ansi@7.1.2&quot;,&quot;strip-ansi@7.1.2&quot;]
  ⨯ unable to get local issuer certificate  failedTask=build stackTrace=RequestError: unable to get local issuer certificate
    at ClientRequest.&lt;anonymous&gt; (/nix/var/nix/builds/nix-23221-4166458257/source/node_modules/got/dist/source/core/index.js:970:111)
    at Object.onceWrapper (node:events:631:26)
    at ClientRequest.emit (node:events:521:24)
    at ClientRequest.origin.emit (/nix/var/nix/builds/nix-23221-4166458257/source/node_modules/@szmarczak/http-timer/dist/source/index.js:43:20)
    at emitErrorEvent (node:_http_client:109:11)
    at TLSSocket.socketErrorListener (node:_http_client:593:5)
    at TLSSocket.emit (node:events:509:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
    at TLSSocket.onConnectSecure (node:internal/tls/wrap:1656:34)
    at TLSSocket.emit (node:events:509:28)
    at TLSSocket._finishInit (node:internal/tls/wrap:1102:8)
    at TLSWrap.ssl.onhandshakedone (node:internal/tls/wrap:888:12)</pre>
