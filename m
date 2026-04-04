From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: 1.26.2 -> 1.26.3
Date: Sat, 04 Apr 2026 02:53:55 +0000
Message-ID: <506423.c4186111118@nixpkgs.nixlore.dev>
In-Reply-To: <506423@nixpkgs.nixlore.dev>
References: <506423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506423#issuecomment-4186111118
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crash with error
```
App threw an error during load
Error: Cannot find module 'ee-first'
Require stack:
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/on-finished/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/finalhandler/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/lib/application.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/lib/express.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/out/main/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1463:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:140362)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1073:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1078:22)
    at Module._load (node:internal/modules/cjs/loader:1249:25)
    at c._load (node:electron/js2c/node_init:2:17999)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at Object.<anonymous> (/nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/on-finished/index.js:24:13)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module 'ee-first'
Require stack:
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/on-finished/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/finalhandler/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/lib/application.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/lib/express.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/express/index.js
- /nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/out/main/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1463:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:140362)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1073:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1078:22)
    at Module._load (node:internal/modules/cjs/loader:1249:25)
    at c._load (node:electron/js2c/node_init:2:17999)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1563:12)
    at require (node:internal/modules/helpers:152:16)
    at Object.<anonymous> (/nix/store/zzbs02r7009dqr9smd74yvkbg1vqw30q-sparkle-1.26.3/lib/sparkle/resources/app.asar/node_modules/on-finished/index.js:24:13)
```
