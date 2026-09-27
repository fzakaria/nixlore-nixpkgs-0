From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_12: 12.3.4 -> 12.9.0
Date: Sun, 27 Sep 2026 10:39:36 +0000
Message-ID: <566850.c5855107479@nixpkgs.nixlore.dev>
In-Reply-To: <566850@nixpkgs.nixlore.dev>
References: <566850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566850#issuecomment-5855107479
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566850`
Commit: `810f8a4d9d346310f49b60cb13fe4be4d7b4596b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- authelia
- tests.pnpm.pnpm_12_v4
- zulip

  :white_check_mark: 3 packages built:

- pnpm (pnpm_12)
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured

---

tests.pnpm.pnpm_12_v4
<pre>+ @types/node 25.9.6
+ typescript 6.0.3

Done in 113ms using pnpm v12.7.0
Patching scripts
patching script interpreter paths in node_modules/@types node_modules/typescript node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm node_modules/.pnpm-workspace-state-v1.json
node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/typescript@6.0.3/node_modules/typescript/node_modules/.bin/tsc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/typescript@6.0.3/node_modules/typescript/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/typescript@6.0.3/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/z5piarlh57mjwr4c9w318ay97sxr6c9m-nodejs-slim-24.20.0/bin/node&quot;
node_modules/.pnpm/typescript@6.0.3/node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/z5piarlh57mjwr4c9w318ay97sxr6c9m-nodejs-slim-24.20.0/bin/node&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
$ tsc
/build/src/node_modules/.bin/tsc: line 44: sed: command not found
/build/src/node_modules/.bin/tsc: line 50: uname: command not found
/build/src/node_modules/.bin/tsc: line 76: cd: null directory
[ELIFECYCLE] Command failed with exit code 1.</pre>

zulip
<pre>node_modules/.pnpm/update-browserslist-db@1.3.3_browserslist@4.29.0/node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v6wsd9nyglmwh32yn7w8z11dq9cksg4m-nodejs-24.20.0/bin/node&quot;
node_modules/.pnpm/open@11.0.4/node_modules/open/node_modules/.bin/is-inside-container: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/open@11.0.4/node_modules/open/xdg-open: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/@babel+traverse@7.29.8_supports-color@10.2.2/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/prop-types@15.8.1/node_modules/prop-types/node_modules/.bin/loose-envify: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/node_modules/.bin/is-inside-container: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/node_modules/.bin/is-docker: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v6wsd9nyglmwh32yn7w8z11dq9cksg4m-nodejs-24.20.0/bin/node&quot;
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/node_modules/.bin/mkdirp: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v6wsd9nyglmwh32yn7w8z11dq9cksg4m-nodejs-24.20.0/bin/node&quot;
node_modules/.pnpm/eslint@10.10.0_jiti@2.7.0_supports-color@10.2.2/node_modules/eslint/node_modules/.bin/jiti: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/eslint@10.10.0_jiti@2.7.0_supports-color@10.2.2/node_modules/eslint/node_modules/.bin/eslint: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/eslint@10.10.0_jiti@2.7.0_supports-color@10.2.2/node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/v6wsd9nyglmwh32yn7w8z11dq9cksg4m-nodejs-24.20.0/bin/node&quot;
node_modules/.pnpm/@electron+get@5.1.0_supports-color@10.2.2/node_modules/@electron/get/node_modules/.bin/semver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/build/source/node_modules/.bin/electron-vite: line 44: sed: command not found
/build/source/node_modules/.bin/electron-vite: line 50: uname: command not found
/build/source/node_modules/.bin/electron-vite: line 76: cd: null directory</pre>
