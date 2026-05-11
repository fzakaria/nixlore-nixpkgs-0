From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 11 May 2026 21:56:48 +0000
Message-ID: <487711.c4425499502@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4425499502
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487711`
Commit: `fe280592eac2dcbe99f8165bd2acae06d675cbf9`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mattermost-desktop

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- signal-desktop

---

Error logs: `aarch64-darwin`

mattermost-desktop
<pre>npm error       |                ^~~~~~~~~~~~~~~~~~~
npm error /nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INFocusStatusCenter.h:22:12: note: &#x27;INFocusStatusCenter&#x27; has been marked as being introduced in macOS 12.0 here, but the deployment target is macOS 10.7.0
npm error    22 | @interface INFocusStatusCenter : NSObject
npm error       |            ^
npm error ../lib/focus-center.mm:37:16: note: enclose &#x27;INFocusStatusCenter&#x27; in an @available check to silence this warning
npm error    36 |         auto isFocused =
npm error    37 |             [[[INFocusStatusCenter defaultCenter] focusStatus] isFocused];
npm error       |                ^~~~~~~~~~~~~~~~~~~
npm error 5 errors generated.
npm error make: *** [focuscenter.target.mk:132: Release/obj.target/focuscenter/lib/focus-center.o] Error 1
npm error make: Leaving directory &#x27;/nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/source/node_modules/macos-notification-state/build&#x27;
npm error Error: `make` failed with exit code: 2
npm error     at ChildProcess.&lt;anonymous&gt; (/nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/source/node_modules/node-gyp/lib/build.js:219:23)
npm error
npm error
npm error   ⨯ node-gyp failed to rebuild &#x27;/nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/source/node_modules/macos-notification-state&#x27;  failedTask=installAppDeps stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/source/node_modules/macos-notification-state&#x27;
npm error     at ChildProcess.&lt;anonymous&gt; (file:///nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
npm error     at ChildProcess.emit (node:events:508:28)
npm error     at ChildProcess._handle.onexit (node:internal/child_process:294:12)
npm error A complete log of this run can be found in: /nix/var/nix/b/2pr4zr13qgmd0vq16ym383r5zr/cache/_logs/2026-05-11T21_51_42_023Z-debug-0.log</pre>
