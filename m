From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: 6.1.0 -> 6.1.1
Date: Wed, 08 Apr 2026 10:28:17 +0000
Message-ID: <507816.c4205582690@nixpkgs.nixlore.dev>
In-Reply-To: <507816@nixpkgs.nixlore.dev>
References: <507816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507816#issuecomment-4205582690
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507816`
Commit: [`476cb019c54d99bc45123cafb869e6b09fe4d172`](https://github.com/NixOS/nixpkgs/commit/476cb019c54d99bc45123cafb869e6b09fe4d172) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/476cb019c54d99bc45123cafb869e6b09fe4d172..pull/507816/head))
Merge: [`6a041ce34ecf899bd3d738f0c49069c3a8e71147`](https://github.com/NixOS/nixpkgs/commit/6a041ce34ecf899bd3d738f0c49069c3a8e71147)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/24130345081

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mattermost-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mattermost-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mattermost-desktop

---

Error logs: `x86_64-darwin`

mattermost-desktop
<pre>npm error macos-notification-state@3.0.0 ✔
npm error   • electron-builder  version=26.6.0
npm error   • loaded configuration  file=/nix/build/nix-3907-100901274/source/electron-builder.json
npm error   • executing @electron/rebuild  electronVersion=40.8.4 arch=x64 buildFromSource=false workspaceRoot=/nix/build/nix-3907-100901274/source projectDir=./ appDir=./
npm error   • installing native dependencies  arch=x64
npm error   • preparing       moduleName=macos-notification-state arch=x64
npm error   ⨯ (node:9469) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
npm error (Use `node --trace-deprecation ...` to show where the warning was created)
npm error gyp: No Xcode or CLT version detected!
npm error Error: `gyp` failed with exit code: 1
npm error     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-3907-100901274/source/node_modules/node-gyp/lib/configure.js:317:18)
npm error     at ChildProcess.emit (node:events:508:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
npm error
npm error
npm error   ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-3907-100901274/source/node_modules/macos-notification-state&#x27;  failedTask=installAppDeps stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-3907-100901274/source/node_modules/macos-notification-state&#x27;
npm error     at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-3907-100901274/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
npm error     at ChildProcess.emit (node:events:508:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
npm error A complete log of this run can be found in: /nix/build/nix-3907-100901274/cache/_logs/2026-04-08T10_26_41_854Z-debug-0.log</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mattermost-desktop

---

Error logs: `aarch64-darwin`

mattermost-desktop
<pre>npm error       |                ^~~~~~~~~~~~~~~~~~~
npm error /nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFocusStatusCenter.h:22:12: note: &#x27;INFocusStatusCenter&#x27; has been marked as being introduced in macOS 12.0 here, but the deployment target is macOS 10.7.0
npm error    22 | @interface INFocusStatusCenter : NSObject
npm error       |            ^
npm error ../lib/focus-center.mm:37:16: note: enclose &#x27;INFocusStatusCenter&#x27; in an @available check to silence this warning
npm error    36 |         auto isFocused =
npm error    37 |             [[[INFocusStatusCenter defaultCenter] focusStatus] isFocused];
npm error       |                ^~~~~~~~~~~~~~~~~~~
npm error 5 errors generated.
npm error make: *** [focuscenter.target.mk:132: Release/obj.target/focuscenter/lib/focus-center.o] Error 1
npm error make: Leaving directory &#x27;/nix/build/nix-8553-2178538145/source/node_modules/macos-notification-state/build&#x27;
npm error Error: `make` failed with exit code: 2
npm error     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-8553-2178538145/source/node_modules/node-gyp/lib/build.js:219:23)
npm error
npm error
npm error   ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-8553-2178538145/source/node_modules/macos-notification-state&#x27;  failedTask=installAppDeps stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-8553-2178538145/source/node_modules/macos-notification-state&#x27;
npm error     at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-8553-2178538145/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
npm error     at ChildProcess.emit (node:events:508:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
npm error A complete log of this run can be found in: /nix/build/nix-8553-2178538145/cache/_logs/2026-04-08T10_23_55_168Z-debug-0.log</pre>
