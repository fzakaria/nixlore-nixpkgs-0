From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.10.0 -> 1.11.1
Date: Mon, 08 Dec 2025 00:47:26 +0000
Message-ID: <459342.c3623980594@nixpkgs.nixlore.dev>
In-Reply-To: <459342@nixpkgs.nixlore.dev>
References: <459342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459342#issuecomment-3623980594
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459342`
Commit: `0e304b175a4fe3cabde93d84359d2974076c7a03`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gale

---

Error logs: `x86_64-linux`

gale
<pre>node_modules/.pnpm/svelte-check@4.2.2_picomatch@4.0.3_svelte@5.34.9_typescript@5.8.3/node_modules/svelte-check/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/svelte-check@4.2.2_picomatch@4.0.3_svelte@5.34.9_typescript@5.8.3/node_modules/svelte-check/bin/svelte-check: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esparse.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/@tailwindcss+node@4.1.11/node_modules/@tailwindcss/node/node_modules/.bin/jiti: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/mkdirp@3.0.1/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/acorn@8.15.0/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/prettier-plugin-tailwindcss@0.6.13_prettier-plugin-svelte@3.4.0_prettier@3.6.2_svelte@5.34.9__prettier@3.6.2/node_modules/prettier-plugin-tailwindcss/node_modules/.bin/prettier: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/@sveltejs+vite-plugin-svelte@4.0.4_svelte@5.34.9_vite@5.4.19_lightningcss@1.30.1_/node_modules/@sveltejs/vite-plugin-svelte/node_modules/.bin/vite: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.7.0) : @tauri-apps/api (v2.6.0)</pre>
