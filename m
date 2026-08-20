From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.9.11 -> 2.2.3
Date: Thu, 20 Aug 2026 00:20:51 +0000
Message-ID: <554221.r4977905402@nixpkgs.nixlore.dev>
In-Reply-To: <554221@nixpkgs.nixlore.dev>
References: <554221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554221#pullrequestreview-4977905402
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't launch for me:
```
App threw an error during load
Error: Cannot find module '/nix/store/00biia5sfna4nip9bcwjk370ki2hn4br-cherry-studio-2.0.7/opt/cherry-studio/resources/app.asar/node_modules/@cherrystudio/dsh-bridge/dist/index.cjs'
    at createEsmNotFoundErr (node:internal/modules/cjs/loader:1561:15)
    at finalizeEsmResolution (node:internal/modules/cjs/loader:1550:9)
    at resolveExports (node:internal/modules/cjs/loader:714:14)
    at Module._findPath (node:internal/modules/cjs/loader:781:31)
    at Module._resolveFilename (node:internal/modules/cjs/loader:1509:27)
    at s._resolveFilename (node:electron/js2c/browser_init:2:140688)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1078:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1102:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1129:12)
    at Module._load (node:internal/modules/cjs/loader:1301:5)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module '/nix/store/00biia5sfna4nip9bcwjk370ki2hn4br-cherry-studio-2.0.7/opt/cherry-studio/resources/app.asar/node_modules/@cherrystudio/dsh-bridge/dist/index.cjs'
    at createEsmNotFoundErr (node:internal/modules/cjs/loader:1561:15)
    at finalizeEsmResolution (node:internal/modules/cjs/loader:1550:9)
    at resolveExports (node:internal/modules/cjs/loader:714:14)
    at Module._findPath (node:internal/modules/cjs/loader:781:31)
    at Module._resolveFilename (node:internal/modules/cjs/loader:1509:27)
    at s._resolveFilename (node:electron/js2c/browser_init:2:140688)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1078:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1102:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1129:12)
    at Module._load (node:internal/modules/cjs/loader:1301:5)
```

Can you confirm if this was human written? If not, please follow what's written in the AI policy.
