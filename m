From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gale
Date: Sun, 07 Dec 2025 23:52:43 +0000
Message-ID: <468830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468830
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Install gale

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3px0g9dfjg6vyr26jsj29dmbgj9jv5xf-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
unpackPhase completed in 35 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/src-tauri/Cargo.lock and /build/gale-1.10.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing pnpmConfigHook
Using fetcherVersion: 1
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +196

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 196, reused 0, downloaded 0, added 0
Progress: resolved 196, reused 7, downloaded 0, added 0
Progress: resolved 196, reused 51, downloaded 0, added 0
Progress: resolved 196, reused 120, downloaded 0, added 0
Progress: resolved 196, reused 188, downloaded 0, added 12
Progress: resolved 196, reused 194, downloaded 0, added 56
Progress: resolved 196, reused 195, downloaded 0, added 113
Progress: resolved 196, reused 195, downloaded 0, added 144
Progress: resolved 196, reused 195, downloaded 0, added 171
Progress: resolved 196, reused 196, downloaded 0, added 186
Progress: resolved 196, reused 196, downloaded 0, added 195
Progress: resolved 196, reused 196, downloaded 0, added 196, done

dependencies:
+ @tauri-apps/api 2.6.0
+ @tauri-apps/plugin-clipboard-manager 2.3.0
+ @tauri-apps/plugin-deep-link 2.4.0
+ @tauri-apps/plugin-dialog 2.3.0
+ @tauri-apps/plugin-http 2.5.0
+ @tauri-apps/plugin-os 2.3.0
+ @tauri-apps/plugin-process 2.3.0
+ @tauri-apps/plugin-shell 2.3.0
+ @tauri-apps/plugin-updater 2.9.0
+ bits-ui 2.8.10
+ clsx 2.1.1
+ highlight.js 11.11.1
+ js-convert-case 4.2.0
+ rehype-highlight 7.0.2
+ rehype-raw 7.0.0
+ runed 0.29.1
+ svelte-exmarkdown 5.0.2

devDependencies:
+ @iconify/svelte 5.0.0
+ @sveltejs/adapter-static 3.0.8
+ @sveltejs/kit 2.22.2
+ @sveltejs/vite-plugin-svelte 4.0.4
+ @tailwindcss/vite 4.1.11
+ prettier 3.6.2
+ prettier-plugin-svelte 3.4.0
+ prettier-plugin-tailwindcss 0.6.13
+ svelte 5.34.9
+ svelte-check 4.2.2
+ tailwindcss 4.1.11
+ tailwindcss-palette-generator 0.10.0
+ tslib 2.8.1
+ typescript 5.8.3
+ vite 5.4.19

Done in 4s using pnpm v10.24.0
Patching scripts
patching script interpreter paths in node_modules/@iconify node_modules/@sveltejs node_modules/@tailwindcss node_modules/@tauri-apps node_modules/bits-ui node_modules/clsx node_modules/highlight.js node_modules/js-convert-case node_modules/prettier nod>
node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.bin/svelte-kit: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.bin/svelte-check: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/@sveltejs+acorn-typescript@1.0.5_acorn@8.15.0/node_modules/@sveltejs/acorn-typescript/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/@tailwindcss+vite@4.1.11_vite@5.4.19_lightningcss@1.30.1_/node_modules/@tailwindcss/vite/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/rollup@4.44.1/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/vite@5.4.19_lightningcss@1.30.1/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@5.4.19_lightningcss@1.30.1/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@5.4.19_lightningcss@1.30.1/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/prettier-plugin-svelte@3.4.0_prettier@3.6.2_svelte@5.34.9/node_modules/prettier-plugin-svelte/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/s>
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/jiti@2.4.2/node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/svelte-check@4.2.2_svelte@5.34.9_typescript@5.8.3/node_modules/svelte-check/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/svelte-check@4.2.2_svelte@5.34.9_typescript@5.8.3/node_modules/svelte-check/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/svelte-check@4.2.2_svelte@5.34.9_typescript@5.8.3/node_modules/svelte-check/bin/svelte-check: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/postcss@8.5.6/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/svelte@5.34.9/node_modules/svelte/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/tar@7.4.3/node_modules/tar/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/prettier@3.6.2/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@sveltejs+kit@2.22.2_@sveltejs+vite-plugin-svelte@4.0.4_svelte@5.34.9_vite@5.4.19_light_f07c5b9c5d2f4de45eafe58fe846282d/node_modules/@sveltejs/kit/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store>
node_modules/.pnpm/@sveltejs+kit@2.22.2_@sveltejs+vite-plugin-svelte@4.0.4_svelte@5.34.9_vite@5.4.19_light_f07c5b9c5d2f4de45eafe58fe846282d/node_modules/@sveltejs/kit/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/stor>
node_modules/.pnpm/@sveltejs+kit@2.22.2_@sveltejs+vite-plugin-svelte@4.0.4_svelte@5.34.9_vite@5.4.19_light_f07c5b9c5d2f4de45eafe58fe846282d/node_modules/@sveltejs/kit/svelte-kit.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/stor>
node_modules/.pnpm/@sveltejs+vite-plugin-svelte-inspector@3.0.1_@sveltejs+vite-plugin-svelte@4.0.4_svelte@_2a7c766fc119365c2455b386d6baf236/node_modules/@sveltejs/vite-plugin-svelte-inspector/node_modules/.bin/vite: interpreter directive changed from ">
node_modules/.pnpm/@sveltejs+adapter-static@3.0.8_@sveltejs+kit@2.22.2_@sveltejs+vite-plugin-svelte@4.0.4__2dc3293315b17e66c142ac19e57ed588/node_modules/@sveltejs/adapter-static/node_modules/.bin/svelte-kit: interpreter directive changed from "#!/bin/s>
node_modules/.pnpm/vitefu@1.0.7_vite@5.4.19_lightningcss@1.30.1_/node_modules/vitefu/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@tailwindcss+node@4.1.11/node_modules/@tailwindcss/node/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
node_modules/.pnpm/mkdirp@3.0.1/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/acorn@8.15.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/l85fis49agvp5q1ild1rfh4rrgmn92sr-nodejs-22.21.1/bin/node"
node_modules/.pnpm/prettier-plugin-tailwindcss@0.6.13_prettier-plugin-svelte@3.4.0_prettier@3.6.2_svelte@5.34.9__prettier@3.6.2/node_modules/prettier-plugin-tailwindcss/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix>
node_modules/.pnpm/@sveltejs+vite-plugin-svelte@4.0.4_svelte@5.34.9_vite@5.4.19_lightningcss@1.30.1_/node_modules/@sveltejs/vite-plugin-svelte/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0z>
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.7.0) : @tauri-apps/api (v2.6.0)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/a1nba2hz1n2pi9xq2yakjg9mfjh975jh-source`

### Notify maintainers

@TomaSajt @notohh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468830
