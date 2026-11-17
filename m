From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluux-messenger: 0.18.2 -> 0.18.3
Date: Tue, 17 Nov 2026 14:19:49 +0000
Message-ID: <589408.c6950695587@nixpkgs.nixlore.dev>
In-Reply-To: <589408@nixpkgs.nixlore.dev>
References: <589408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589408#issuecomment-6950695587
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589408`
Commit: `250a9d08b4cbc21ee91363b45a5ded78123f2231`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- fluux-messenger

---

fluux-messenger
<pre>Built macOS Share Extension for net.processone.fluux (arm64)
node:internal/modules/cjs/loader:1568
  throw err;
  ^

Error: Cannot find module &#x27;/nix/var/nix/builds/nix-78793-70048762/fluux-messenger-0.18.3-source/scripts/tauri-macos-widgets.mjs&#x27;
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

Node.js v24.22.2
       Error beforeBundleCommand `node apps/fluux/scripts/tauri-macos-share.mjs &amp;&amp; node scripts/tauri-macos-widgets.mjs` failed with exit code 1</pre>
