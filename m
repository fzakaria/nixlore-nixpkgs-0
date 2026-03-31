From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.7.9 -> 1.8.4
Date: Tue, 31 Mar 2026 07:45:35 +0000
Message-ID: <500731.c4160601429@nixpkgs.nixlore.dev>
In-Reply-To: <500731@nixpkgs.nixlore.dev>
References: <500731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500731#issuecomment-4160601429
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500731`
Commit: [`2ac412186fa8ec6374eb12957334a2a679354e49`](https://github.com/NixOS/nixpkgs/commit/2ac412186fa8ec6374eb12957334a2a679354e49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ac412186fa8ec6374eb12957334a2a679354e49..pull/500731/head))
Merge: [`a01bd907340dceed7abc9b2b9078163f958ebc4c`](https://github.com/NixOS/nixpkgs/commit/a01bd907340dceed7abc9b2b9078163f958ebc4c)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/23785806497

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
<pre>  • loaded configuration  file=/nix/build/nix-8271-2523249015/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
Skipping install: target (darwin/x64) matches current system
  • detected workspace root for project using packageManager field  pm=pnpm config=pnpm@10.27.0 resolved=/nix/build/nix-8271-2523249015/source projectDir=/nix/build/nix-8271-2523249015/source
  • executing @electron/rebuild  electronVersion=40.8.2 arch=x64 buildFromSource=false workspaceRoot=/nix/build/nix-8271-2523249015/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=@paymoapp/electron-shutdown-handler arch=x64
  ⨯ (node:29889) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
gyp: No Xcode or CLT version detected!
Error: `gyp` failed with exit code: 1
    at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-8271-2523249015/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/lib/configure.js:317:18)
    at ChildProcess.emit (node:events:508:28)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)

  ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-8271-2523249015/source/node_modules/.pnpm/@paymoapp+electron-shutdown-handler@1.1.2/node_modules/@paymoapp/electron-shutdown-handler&#x27;  failedTask=build stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-8271-2523249015/source/node_modules/.pnpm/@paymoapp+electron-shutdown-handler@1.1.2/node_modules/@paymoapp/electron-shutdown-handler&#x27;
    at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-8271-2523249015/source/node_modules/.pnpm/@electron+rebuild@4.0.3/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
    at ChildProcess.emit (node:events:508:28)
    at ChildProcess._handle.onexit (node:internal/child_process:294:12)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cherry-studio
