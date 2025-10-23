From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 23 Oct 2025 14:10:20 +0000
Message-ID: <454909.c3437245477@nixpkgs.nixlore.dev>
In-Reply-To: <454909@nixpkgs.nixlore.dev>
References: <454909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454909#issuecomment-3437245477
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454909`
Commit: [`657f3a43f490557ac3f317878802197bdadff5e8`](https://github.com/NixOS/nixpkgs/commit/657f3a43f490557ac3f317878802197bdadff5e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/657f3a43f490557ac3f317878802197bdadff5e8..pull/454909/head))
Merge: [`a92e43b413ea77a6def965613f3276c73f7517ab`](https://github.com/NixOS/nixpkgs/commit/a92e43b413ea77a6def965613f3276c73f7517ab)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18751016930

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fish-lsp

---

Error logs: `x86_64-linux`

fish-lsp
<pre>node_modules/tldts/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/tsx/dist/cli.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/vite-node/vite-node.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/vitest/vitest.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/why-is-node-running/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
node_modules/yaml/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
error Command &quot;setup&quot; not found.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fish-lsp

---

Error logs: `aarch64-linux`

fish-lsp
<pre>node_modules/tldts/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/tsx/dist/cli.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/vite-node/vite-node.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/vitest/vitest.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/why-is-node-running/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
node_modules/yaml/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/82qylyr9s3i07hwvab44cbi0w4dc74ix-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
error Command &quot;setup&quot; not found.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fish-lsp

---

Error logs: `aarch64-darwin`

fish-lsp
<pre>node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/npm-run-all/bin/run-p/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/npm-run-all/bin/run-s/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/npm-run-all/bin/npm-run-all/index.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/npm-run-all/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/npm-run-all/node_modules/which/bin/which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/@esbuild/openharmony-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot;
finished yarnConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
error Command &quot;setup&quot; not found.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
