From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Fri, 13 Nov 2026 09:00:03 +0000
Message-ID: <587554.c6848560318@nixpkgs.nixlore.dev>
In-Reply-To: <587554@nixpkgs.nixlore.dev>
References: <587554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587554#issuecomment-6848560318
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587554`
Commit: `8f29b321a2b9547e9b8a4073a03c3a4387a5e7d0`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- rstudioServerWrapper
- rstudio-server
- rstudioWrapper
- rstudio

---

rstudio-server
<pre>node_modules/sass/sass.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/esbuild-windows-32/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/flat/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/esbuild-windows-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/touch/bin/nodetouch.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/@eslint/eslintrc/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/mime/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/mime/src/build.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/espree/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/acorn-jsx/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/en_AU.aff&#x27;: File exists</pre>

rstudio
<pre>node_modules/vite/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/vite/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/vite/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/@posit-dev/positron-test-electron/out/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/vite-plugin-top-level-await/node_modules/uuid/dist/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash&quot;
node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/rollup-plugin-terser/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/@eslint/eslintrc/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tsup/dist/cli-default.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tsup/dist/cli-node.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tsup/node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tsup/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
node_modules/tsup/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/en_AU.aff&#x27;: File exists</pre>
