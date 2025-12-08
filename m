From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.24.0 -> 10.25.0
Date: Mon, 08 Dec 2025 16:44:52 +0000
Message-ID: <469019.c3627970293@nixpkgs.nixlore.dev>
In-Reply-To: <469019@nixpkgs.nixlore.dev>
References: <469019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469019#issuecomment-3627970293
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469019`
Commit: `aa1a5ec1ec25cf33a38f04a0d3db7e803cd25cef`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- atuin-desktop
- gale
- pingvin-share.backend
- sftool-gui
- zenn-cli

  :white_check_mark: 76 packages built:

- apache-answer
- astro-language-server
- authelia
- bash-language-server
- bumpp
- cdxgen
- changelogen
- conventional-changelog-cli
- cspell
- dep-scan
- dep-scan.dist
- documenso
- e-search
- equibop
- equicord
- fedistar
- feishin
- folo
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- ghostfolio
- gitbutler
- gitea
- gitea.data
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- linkwarden
- memos
- mgrep
- moonlight
- n8n
- ni
- nrm
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- prisma
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- signal-desktop
- splayer
- svelte-check
- svelte-language-server
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- voicevox
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vue-language-server
- webcord-vencord
- woodpecker-server
- youtube-music
- zipline

---

Error logs: `x86_64-linux`

atuin-desktop
<pre>node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/tsv2csv: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/installServerIntoExtension: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/tsv2json: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/tldts: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/markdown-it: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
Finished pnpmConfigHook
configurePhase completed in 2 minutes 22 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\rebuilt dependencies successfully
\cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu --config /build/.attr-195y1vlfnhpn6nj90s7rzplvx8fr8hy56ccrjv7l6lkkdbza46bz
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri-plugin-notification (v2.3.3) : @tauri-apps/plugin-notification (v2.2.1)</pre>

gale
<pre>node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsc: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsserver: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/mkdirp@3.0.1/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/prettier@3.6.2/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node&quot;
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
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

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/5c48fdyb6xa365hvlnrbx2j9vgb531i5-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

sftool-gui
<pre>node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.5.0)</pre>

Those 5 packages also fail on master.
