From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_12: 12.3.4 -> 12.4.2
Date: Thu, 17 Sep 2026 22:23:43 +0000
Message-ID: <563529.c5722030521@nixpkgs.nixlore.dev>
In-Reply-To: <563529@nixpkgs.nixlore.dev>
References: <563529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563529#issuecomment-5722030521
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563529`
Commit: `e7d7f82029523dcf42ca95a491435e2d69c31eb6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.pnpm.pnpm_12_v4

  ✅ 3 packages built:

- pnpm (pnpm_12)
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm-workspaces.legacy

---

tests.pnpm.pnpm_12_v4
<pre>/build/src/node_modules/.bin/tsc: line 32: uname: command not found
node:internal/modules/cjs/loader:1568
  throw err;
  ^

Error: Cannot find module &#x27;/typescript/bin/tsc&#x27;
    at Module._resolveFilename (node:internal/modules/cjs/loader:1564:15)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1118:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1142:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1169:12)
    at Module._load (node:internal/modules/cjs/loader:1341:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
    at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
    at node:internal/main/run_main_module:33:47 {
  code: &#x27;MODULE_NOT_FOUND&#x27;,
  requireStack: []
}

Node.js v24.20.0
[ELIFECYCLE] Command failed with exit code 1.</pre>
