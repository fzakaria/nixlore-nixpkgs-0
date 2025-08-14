From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 2.8.1 -> 2.9.1
Date: Thu, 14 Aug 2025 08:36:23 +0000
Message-ID: <433573.r3119588929@nixpkgs.nixlore.dev>
In-Reply-To: <433573@nixpkgs.nixlore.dev>
References: <433573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433573#pullrequestreview-3119588929
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to run:
```console
 ❯ /nix/store/ss490b0n5mq1kp312mxn8zwlhs2x0wpg-bruno-2.9.1/bin/bruno  
App threw an error during load
Error: Cannot find module '/nix/store/ss490b0n5mq1kp312mxn8zwlhs2x0wpg-bruno-2.9.1/opt/bruno/resources/app.asar/node_modules/@usebruno/filestore/dist/cjs/index.js'. Please verify that the package.json has a valid "main" entry
    at tryPackage (node:internal/modules/cjs/loader:518:19)
    at Module._findPath (node:internal/modules/cjs/loader:803:18)
    at Module._resolveFilename (node:internal/modules/cjs/loader:1394:27)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129632)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1064:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1069:22)
    at Module._load (node:internal/modules/cjs/loader:1218:37)
    at c._load (node:electron/js2c/node_init:2:18013)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:242:24)
    at Module.require (node:internal/modules/cjs/loader:1494:12)
    at require (node:internal/modules/helpers:135:16)
    at Object.<anonymous> (/nix/store/ss490b0n5mq1kp312mxn8zwlhs2x0wpg-bruno-2.9.1/opt/bruno/resources/app.asar/src/ipc/collection.js:19:5)
    at Module._compile (node:internal/modules/cjs/loader:1738:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1904:10)
    at Module.load (node:internal/modules/cjs/loader:1472:32)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module '/nix/store/ss490b0n5mq1kp312mxn8zwlhs2x0wpg-bruno-2.9.1/opt/bruno/resources/app.asar/node_modules/@usebruno/filestore/dist/cjs/index.js'. Please verify that the package.json has a valid "main" entry
    at tryPackage (node:internal/modules/cjs/loader:518:19)
    at Module._findPath (node:internal/modules/cjs/loader:803:18)
    at Module._resolveFilename (node:internal/modules/cjs/loader:1394:27)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129632)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1064:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1069:22)
    at Module._load (node:internal/modules/cjs/loader:1218:37)
    at c._load (node:electron/js2c/node_init:2:18013)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:242:24)
    at Module.require (node:internal/modules/cjs/loader:1494:12)
    at require (node:internal/modules/helpers:135:16)
    at Object.<anonymous> (/nix/store/ss490b0n5mq1kp312mxn8zwlhs2x0wpg-bruno-2.9.1/opt/bruno/resources/app.asar/src/ipc/collection.js:19:5)
    at Module._compile (node:internal/modules/cjs/loader:1738:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1904:10)
    at Module.load (node:internal/modules/cjs/loader:1472:32)
```
