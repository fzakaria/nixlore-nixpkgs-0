From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-id: 1.6.4 -> 1.7.0
Date: Tue, 12 Aug 2025 14:11:38 +0000
Message-ID: <432938.c3179523031@nixpkgs.nixlore.dev>
In-Reply-To: <432938@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938#issuecomment-3179523031
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with `nix build github:marcusramberg/nixpkgs/marcus/pocket-id-170#pocket-id`

build logs
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rs4l6q23pjach5w9p8kgsz8svy7xsid6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Using fetcherVersion: 1
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Scope: all 3 workspace projects
Lockfile is up to date, resolution step is skipped
Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1APackages: [32m+369[39m[0K

Progress: resolved [96m1[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m0[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m14[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m27[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m39[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m68[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m97[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m106[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m135[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m140[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m141[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m142[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m143[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m151[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m155[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m164[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m165[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m174[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m177[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m178[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m187[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m192[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m193[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m197[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m209[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m213[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m214[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m232[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m242[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m291[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m316[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m322[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m333[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m339[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m364[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m367[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m368[39m, downloaded [96m0[39m, added [96m0[39m
[1AProgress: resolved [96m369[39m, reused [96m368[39m, downloaded [96m0[39m, added [96m27[39m
[1AProgress: resolved [96m369[39m, reused [96m368[39m, downloaded [96m0[39m, added [96m59[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m99[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m139[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m143[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m151[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m163[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m176[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m184[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m197[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m211[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m216[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m246[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m278[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m317[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m340[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m366[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m368[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m369[39m
[1AProgress: resolved [96m369[39m, reused [96m369[39m, downloaded [96m0[39m, added [96m369[39m, done
Done in 15.6s using pnpm v10.13.1
Patching scripts
patching script interpreter paths in node_modules/.modules.yaml node_modules/.pnpm node_modules/.pnpm-workspace-state-v1.json
node_modules/.pnpm/@tailwindcss+vite@4.1.11_vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1_/node_modules/@tailwindcss/vite/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/jiti@2.5.1/node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/tar@7.4.3/node_modules/tar/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/mkdirp@3.0.1/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1/node_modules/vite/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/esbuild@0.25.8/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/rollup@4.45.3/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/qrcode@1.5.4/node_modules/qrcode/bin/qrcode: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss@8.5.6/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/sveltekit-superforms@2.27.1_@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0_sve_61df8001543fc27a86fa44e4ec6836e4/node_modules/sveltekit-superforms/node_modules/.bin/svelte-kit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/sveltekit-superforms@2.27.1_@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0_sve_61df8001543fc27a86fa44e4ec6836e4/node_modules/sveltekit-superforms/node_modules/.bin/valibot-json-schema: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0_svelte@5.36.17_vite@7.0.6_@type_82bc29032f45a0c9ba15d0975b980029/node_modules/@sveltejs/kit/svelte-kit.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0_svelte@5.36.17_vite@7.0.6_@type_82bc29032f45a0c9ba15d0975b980029/node_modules/@sveltejs/kit/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0_svelte@5.36.17_vite@7.0.6_@type_82bc29032f45a0c9ba15d0975b980029/node_modules/@sveltejs/kit/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/acorn@8.15.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@sveltejs+vite-plugin-svelte@6.1.0_svelte@5.36.17_vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1_/node_modules/@sveltejs/vite-plugin-svelte/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@sveltejs+acorn-typescript@1.0.5_acorn@8.15.0/node_modules/@sveltejs/acorn-typescript/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/vitefu@1.1.1_vite@7.0.6_@types+node@22.16.5_jiti@2.5.1_lightningcss@1.30.1_/node_modules/vitefu/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@sveltejs+vite-plugin-svelte-inspector@5.0.0_@sveltejs+vite-plugin-svelte@6.1.0_svelte@_5594efd38ba0ea2757d82b08f8892f7f/node_modules/@sveltejs/vite-plugin-svelte-inspector/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/svelte@5.36.17/node_modules/svelte/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@gcornut+valibot-json-schema@0.42.0_esbuild@0.25.8_typescript@5.8.3/node_modules/@gcornut/valibot-json-schema/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@gcornut+valibot-json-schema@0.42.0_esbuild@0.25.8_typescript@5.8.3/node_modules/@gcornut/valibot-json-schema/node_modules/.bin/esr: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/valibot@0.42.1_typescript@5.8.3/node_modules/valibot/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/valibot@0.42.1_typescript@5.8.3/node_modules/valibot/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild-runner@2.2.2_esbuild@0.25.8/node_modules/esbuild-runner/bin/esr.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild-runner@2.2.2_esbuild@0.25.8/node_modules/esbuild-runner/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/valibot@1.1.0_typescript@5.8.3/node_modules/valibot/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/valibot@1.1.0_typescript@5.8.3/node_modules/valibot/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@inlang+paraglide-js@2.2.0/node_modules/@inlang/paraglide-js/bin/run.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@inlang+paraglide-js@2.2.0/node_modules/@inlang/paraglide-js/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/comment-json@4.2.5/node_modules/comment-json/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/comment-json@4.2.5/node_modules/comment-json/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@inlang+sdk@2.4.9/node_modules/@inlang/sdk/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@lix-js+sdk@0.4.7/node_modules/@lix-js/sdk/node_modules/.bin/human-id: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@lix-js+sdk@0.4.7/node_modules/@lix-js/sdk/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/human-id@4.1.1/node_modules/human-id/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/sqlite-wasm-kysely@0.3.0_kysely@0.27.6/node_modules/sqlite-wasm-kysely/node_modules/.bin/sqlite-wasm: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/uuid@10.0.0/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/unplugin@2.3.5/node_modules/unplugin/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@inlang+plugin-message-format@4.0.0/node_modules/@inlang/plugin-message-format/node_modules/.bin/flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/flat@6.0.1/node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint@9.32.0_jiti@2.5.1/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint@9.32.0_jiti@2.5.1/node_modules/eslint/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.7.0_eslint@9.32.0_jiti@2.5.1_/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@sveltejs+adapter-static@3.0.8_@sveltejs+kit@2.26.1_@sveltejs+vite-plugin-svelte@6.1.0__21238ab09ca287f22d71e61d80d74b0b/node_modules/@sveltejs/adapter-static/node_modules/.bin/svelte-kit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@3.3.1/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/espree@10.4.0/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/cross-spawn@7.0.6/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.15.0/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-config-prettier@10.1.8_eslint@9.32.0_jiti@2.5.1_/node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-config-prettier@10.1.8_eslint@9.32.0_jiti@2.5.1_/node_modules/eslint-config-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-svelte@3.11.0_eslint@9.32.0_jiti@2.5.1__svelte@5.36.17/node_modules/eslint-plugin-svelte/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/eslint-plugin-svelte@3.11.0_eslint@9.32.0_jiti@2.5.1__svelte@5.36.17/node_modules/eslint-plugin-svelte/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/semver@7.7.2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss-selector-parser@7.1.0/node_modules/postcss-selector-parser/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/prettier-plugin-svelte@3.4.0_prettier@3.6.2_svelte@5.36.17/node_modules/prettier-plugin-svelte/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier-plugin-tailwindcss@0.6.14_prettier-plugin-svelte@3.4.0_prettier@3.6.2_svelte@5.36.17__prettier@3.6.2/node_modules/prettier-plugin-tailwindcss/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/svelte-check@4.3.0_picomatch@4.0.3_svelte@5.36.17_typescript@5.8.3/node_modules/svelte-check/bin/svelte-check: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/svelte-check@4.3.0_picomatch@4.0.3_svelte@5.36.17_typescript@5.8.3/node_modules/svelte-check/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/svelte-check@4.3.0_picomatch@4.0.3_svelte@5.36.17_typescript@5.8.3/node_modules/svelte-check/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript-eslint@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/typescript-eslint/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript-eslint@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/typescript-eslint/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/typescript-eslint@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/typescript-eslint/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/prettier@3.6.2/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.38.0_@typescript-eslint+parser@8.38.0_eslint@9.32.0__0b05369d7062c50b684bd7637710a7b2/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.38.0_@typescript-eslint+parser@8.38.0_eslint@9.32.0__0b05369d7062c50b684bd7637710a7b2/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.38.0_@typescript-eslint+parser@8.38.0_eslint@9.32.0__0b05369d7062c50b684bd7637710a7b2/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+project-service@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/project-service/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+project-service@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/project-service/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+tsconfig-utils@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/tsconfig-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+tsconfig-utils@8.38.0_typescript@5.8.3/node_modules/@typescript-eslint/tsconfig-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-api-utils@2.1.0_typescript@5.8.3/node_modules/ts-api-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/ts-api-utils@2.1.0_typescript@5.8.3/node_modules/ts-api-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@playwright+test@1.54.1/node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@playwright+test@1.54.1/node_modules/@playwright/test/node_modules/.bin/playwright: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/playwright@1.54.1/node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/playwright@1.54.1/node_modules/playwright/node_modules/.bin/playwright-core: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@tailwindcss+node@4.1.11/node_modules/@tailwindcss/node/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+type-utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.38.0_eslint@9.32.0_jiti@2.5.1__typescript@5.8.3/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/bash"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/playwright-core@1.54.1/node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/ywi3gcwj1cjbzb9l0ixqn438z52i3qiw-nodejs-22.17.0/bin/node"
node_modules/.pnpm/node_modules/.bin/paraglide-js: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/svelte-check: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/svelte-kit: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/playwright: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/qrcode: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esr: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/playwright-core: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/human-id: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/valibot-json-schema: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/sqlite-wasm: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> pocket-id-frontend@1.7.0 build /build/source/frontend
> vite build

/nix/store/bsxick84n8bk4y7d1qpbcybamppga93f-stdenv-linux/setup: line 1769:   912 Illegal instruction     (core dumped) pnpm --filter pocket-id-frontend build
```
system metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250731.94def63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8q856jcqi61wfps1vq63fanp8qwbqrsm-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source`
```
