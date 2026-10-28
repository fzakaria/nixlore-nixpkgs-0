From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.1.4 -> 2.2.0
Date: Wed, 28 Oct 2026 16:15:31 +0000
Message-ID: <580104.c6474320060@nixpkgs.nixlore.dev>
In-Reply-To: <580104@nixpkgs.nixlore.dev>
References: <580104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580104#issuecomment-6474320060
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580104`
Commit: `c26f5c0cf3fb81038679b8f99ca3c68f9ab18e26`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- opencode-desktop

  ✅ 1 package built:

- opencode

---

opencode-desktop
<pre>node_modules/.bun/typescript@3.9.10/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@3.9.10/node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@5.4.5/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@5.4.5/node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@6.0.3/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@6.0.3/node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/typescript@7.1.0-beta/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/update-browserslist-db@1.3.1+12f0098455ff50cb/node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/vite@7.3.6+ea05e90f97f750c0/node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/vite@8.2.2+3da8b5321b904a7e/node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/which@5.0.0/node_modules/which/bin/which.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/which@6.0.1/node_modules/which/bin/which.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
node_modules/.bun/yaml@2.9.0/node_modules/yaml/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/j1j9b0w3mhpccdli73ycj5w7nf6fkzqz-nodejs-24.21.0/bin/node&quot;
patching script interpreter paths in packages/ai/node_modules packages/app/node_modules packages/cli/node_modules packages/client/node_modules packages/codemode/node_modules packages/core/node_modules packages/desktop/node_modules packages/gui-plugins/node_modules packages/http-recorder/node_modules packages/httpapi-codegen/node_modules packages/latex/node_modules packages/merman/node_modules packages/patchmark/node_modules packages/plugin-browser/node_modules packages/plugin/node_modules packages/protocol/node_modules packages/schema/node_modules packages/script/node_modules packages/server/node_modules packages/session-ui/node_modules packages/simulation/node_modules packages/theme/node_modules packages/tui/node_modules packages/ui/node_modules packages/util/node_modules
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
error: Cannot find module &#x27;./scripts/utils.ts&#x27; from &#x27;/build/source/packages/desktop/[eval]&#x27;

Bun v1.4.2 (Linux x64)</pre>
