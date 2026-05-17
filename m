From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.3.0 -> 1.4.0
Date: Sun, 17 May 2026 19:32:13 +0000
Message-ID: <520316.c4472270710@nixpkgs.nixlore.dev>
In-Reply-To: <520316@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316#issuecomment-4472270710
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520316`
Commit: [`3bbe54258a68b83f5bd089ac9d19dae07b1d0aba`](https://github.com/NixOS/nixpkgs/commit/3bbe54258a68b83f5bd089ac9d19dae07b1d0aba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bbe54258a68b83f5bd089ac9d19dae07b1d0aba..pull/520316/head))
Merge: [`6065e77a8927ee8528619dfd134544cca7df0c2e`](https://github.com/NixOS/nixpkgs/commit/6065e77a8927ee8528619dfd134544cca7df0c2e)

Logs: https://github.com/Renna42/nixpkgs-review-gha/actions/runs/26000367434

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscreen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openscreen

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openscreen

---

Error logs: `x86_64-darwin`

openscreen
<pre>  • loaded configuration  file=/nix/build/nix-43965-3380550673/source/electron-builder.json5
  • description is missed in the package.json  appPackageFile=/nix/build/nix-43965-3380550673/source/package.json
  • @electron/rebuild already used by electron-builder, please consider to remove excess dependency from devDependencies

To ensure your native dependencies are always matched electron version, simply add script `&quot;postinstall&quot;: &quot;electron-builder install-app-deps&quot; to your `package.json`
  • writing effective config  file=release/1.4.0/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=41.3.0 arch=x64 buildFromSource=true workspaceRoot=/nix/build/nix-43965-3380550673/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=uiohook-napi arch=x64
  ⨯ gyp: No Xcode or CLT version detected!
Error: `gyp` failed with exit code: 1
    at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-43965-3380550673/source/node_modules/node-gyp/lib/configure.js:317:18)
    at ChildProcess.emit (node:events:519:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)

  ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-43965-3380550673/source/node_modules/uiohook-napi&#x27;  failedTask=build stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-43965-3380550673/source/node_modules/uiohook-napi&#x27;
    at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-43965-3380550673/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
    at ChildProcess.emit (node:events:519:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openscreen
