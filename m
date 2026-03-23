From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] cherry-studio: 1.6.7 -> 1.7.9
Date: Mon, 23 Mar 2026 10:19:50 +0000
Message-ID: <501913.c4109505839@nixpkgs.nixlore.dev>
In-Reply-To: <501913@nixpkgs.nixlore.dev>
References: <501913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501913#issuecomment-4109505839
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501913`
Commit: [`daf374aa39c4e60adf08e3fd14ab96be8ada5d34`](https://github.com/NixOS/nixpkgs/commit/daf374aa39c4e60adf08e3fd14ab96be8ada5d34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daf374aa39c4e60adf08e3fd14ab96be8ada5d34..pull/501913/head))
Merge: [`53f1cee017539b36f766abce7752e5842f2b494f`](https://github.com/NixOS/nixpkgs/commit/53f1cee017539b36f766abce7752e5842f2b494f)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23431770581

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cherry-studio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cherry-studio

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cherry-studio

---

Error logs: `x86_64-darwin`

cherry-studio
<pre>  • writing effective config  file=dist/builder-effective-config.yaml
downloading packages ......
node_modules/@img/sharp-darwin-x64 already exists, skipping download...
node_modules/@img/sharp-libvips-darwin-x64 already exists, skipping download...
node_modules/@libsql/darwin-x64 already exists, skipping download...
node_modules/@napi-rs/system-ocr-darwin-x64 already exists, skipping download...
  • executing @electron/rebuild  electronVersion=38.8.4 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=@paymoapp/electron-shutdown-handler arch=x64
  ⨯ gyp: No Xcode or CLT version detected!
Error: `gyp` failed with exit code: 1
    at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-5259-2748415625/source/node_modules/@electron/rebuild/node_modules/node-gyp/lib/configure.js:317:18)
    at ChildProcess.emit (node:events:519:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)

  ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-5259-2748415625/source/node_modules/@paymoapp/electron-shutdown-handler&#x27;  failedTask=build stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-5259-2748415625/source/node_modules/@paymoapp/electron-shutdown-handler&#x27;
    at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-5259-2748415625/source/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
    at ChildProcess.emit (node:events:519:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cherry-studio
