From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Wed, 18 Mar 2026 17:32:01 +0000
Message-ID: <427080.c4084336918@nixpkgs.nixlore.dev>
In-Reply-To: <427080@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#issuecomment-4084336918
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427080`
Commit: [`5d5c30abd3c151864b0131877efced521be17293`](https://github.com/NixOS/nixpkgs/commit/5d5c30abd3c151864b0131877efced521be17293) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d5c30abd3c151864b0131877efced521be17293..pull/427080/head))
Merge: [`179d44b8afc61173784579945d2e1658110b5590`](https://github.com/NixOS/nixpkgs/commit/179d44b8afc61173784579945d2e1658110b5590)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/23257746166

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musicfree-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musicfree-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- musicfree-desktop

---

Error logs: `x86_64-darwin`

musicfree-desktop
<pre>[DATA]
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-9473-3446552189/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-9473-3446552189/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-9473-3446552189/source/node_modules/better-sqlite3&#x27;

An unhandled rejection has occurred inside Forge:
Error: node-gyp failed to rebuild &#x27;/nix/build/nix-9473-3446552189/source/node_modules/better-sqlite3&#x27;
at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-9473-3446552189/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:118:24)
    at ChildProcess.emit (node:events:508:28)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)
  electron-forge:plugin:webpack handling process exit with: { cleanup: true } +3s

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (package) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- musicfree-desktop

---

Error logs: `aarch64-darwin`

musicfree-desktop
<pre>[DATA]
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-4710-117493835/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-4710-117493835/source/node_modules/better-sqlite3&#x27;
[FAILED] node-gyp failed to rebuild &#x27;/nix/build/nix-4710-117493835/source/node_modules/better-sqlite3&#x27;

An unhandled rejection has occurred inside Forge:
Error: node-gyp failed to rebuild &#x27;/nix/build/nix-4710-117493835/source/node_modules/better-sqlite3&#x27;
at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-4710-117493835/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:118:24)
    at ChildProcess.emit (node:events:508:28)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)
  electron-forge:plugin:webpack handling process exit with: { cleanup: true } +940ms

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (package) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
