From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.1.1
Date: Sat, 05 Dec 2026 08:42:16 +0000
Message-ID: <597429.c7435087841@nixpkgs.nixlore.dev>
In-Reply-To: <597429@nixpkgs.nixlore.dev>
References: <597429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597429#issuecomment-7435087841
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0h6lcm26caa0hbw2rrhrg2wy8fg4k67i-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
/build/source/ui/apps/chat /build/source
Configuring npm
Validating consistency between /build/source/ui/apps/chat/package-lock.json and /nix/store/5b8xxcb6349pc6ka5qx7p4ln96a0b6sc-llama-cpp-1.1.1-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/5b8xxcb6349pc6ka5qx7p4ln96a0b6sc-llama-cpp-1.1.1-npm-deps
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

added 666 packages, and audited 674 packages in 10s

270 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/@sveltejs/kit/svelte-kit.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/@storybook/svelte-vite/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/@storybook/svelte-vite/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/katex/src/metrics/format_json.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3g8w9gakpjyqs5cn0rg8xdm97ipbzr6v-python3-3.14.10-env/bin/python3"
node_modules/katex/src/metrics/extract_tfms.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3g8w9gakpjyqs5cn0rg8xdm97ipbzr6v-python3-3.14.10-env/bin/python3"
node_modules/katex/src/metrics/extract_ttfs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3g8w9gakpjyqs5cn0rg8xdm97ipbzr6v-python3-3.14.10-env/bin/python3"
node_modules/katex/src/fonts/generate_fonts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3g8w9gakpjyqs5cn0rg8xdm97ipbzr6v-python3-3.14.10-env/bin/python3"
node_modules/katex/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/http-server/bin/http-server: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/rolldown/bin/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/lz-string/bin/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/sh"
node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/url-join/bin/changelog: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/sh"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/svelte-check/bin/svelte-check: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/eslint/node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/eslint/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/sh"
node_modules/eslint/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash"
node_modules/eslint/node_modules/ajv/scripts/info: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/vite-plugin-devtools-json/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/chromatic/dist/bin.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/recast/example/generic-identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/recast/example/to-while: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/recast/example/identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/recast/example/add-braces: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/storybook/dist/bin/dispatcher.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/is-inside-container/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/opener/bin/opener-bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/mini-svg-data-uri/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/@vite-pwa/assets-generator/bin/pwa-assets-generator.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/033czn1118y9p607y3fhvpmzyp0w0rm4-nodejs-26.14.0/bin/node"
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
rebuilt dependencies successfully
patching script interpreter paths in node_modules
~/source
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
~/source/ui/apps/chat ~/source
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

> @ggml-org/llama-chat@0.4.0 build
> npm run build-pwa-assets && vite build

[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

> @ggml-org/llama-chat@0.4.0 build-pwa-assets
> pwa-assets-generator --root . --config pwa-assets.config.ts && pwa-assets-generator --root . --config pwa-assets-dark.config.ts && node scripts/make-icons-circular.js

[32mZero Config PWA Assets Generator v1.0.4[39m
[35m◐[39m Preparing to generate PWA assets...
[35m◐[39m Resolving instructions...
[32m✔[39m PWA assets ready to be generated, instructions resolved
[35m◐[39m Generating PWA assets from static/favicon.svg image
[35m◐[39m Generating assets for static/favicon.svg...
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/pwa-64x64.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/pwa-192x192.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/pwa-512x512.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/maskable-icon-512x512.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-touch-icon-180x180.png[39m
[32m✔[39m [32mGenerated ICO file: /build/source/ui/apps/chat/static/favicon.ico[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2532x1170.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1170x2532.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2778x1284.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1284x2778.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1179x2556.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2556x1179.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1290x2796.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2796x1290.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-640x1136.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1206x2622.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2622x1206.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-1136x640.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1320x2868.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-750x1334.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-1334x750.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2868x1320.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1640x2360.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2360x1640.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1668x2388.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-2048x2732.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-1488x2266.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2732x2048.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1170x2532.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2388x1668.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-2266x1488.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2532x1170.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1179x2556.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1284x2778.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2778x1284.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2556x1179.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1290x2796.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1206x2622.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-640x1136.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2622x1206.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2796x1290.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-1136x640.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1320x2868.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-750x1334.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-1334x750.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2868x1320.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1640x2360.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2360x1640.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2732x2048.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-2048x2732.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1668x2388.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2388x1668.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-portrait-dark-1488x2266.png[39m
[32m✔[39m [32mGenerated PNG file: /build/source/ui/apps/chat/static/apple-splash-landscape-dark-2266x1488.png[39m
[32m✔[39m Assets generated for static/favicon.svg
[35m◐[39m Generating Html Head Links...
<link rel="icon" href="/favicon.ico" sizes="48x48">
<link rel="icon" href="/favicon.svg" sizes="any" type="image/svg+xml">
<link rel="apple-touch-icon" href="/apple-touch-icon-180x180.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 390px) and (device-height: 844px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1170x2532.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 390px) and (device-height: 844px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2532x1170.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 390px) and (device-height: 844px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1170x2532.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 390px) and (device-height: 844px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2532x1170.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 428px) and (device-height: 926px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1284x2778.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 428px) and (device-height: 926px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2778x1284.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 428px) and (device-height: 926px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1284x2778.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 428px) and (device-height: 926px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2778x1284.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 393px) and (device-height: 852px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1179x2556.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 393px) and (device-height: 852px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2556x1179.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 393px) and (device-height: 852px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1179x2556.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 393px) and (device-height: 852px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2556x1179.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 430px) and (device-height: 932px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1290x2796.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 430px) and (device-height: 932px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2796x1290.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 430px) and (device-height: 932px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1290x2796.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 430px) and (device-height: 932px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2796x1290.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 402px) and (device-height: 874px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1206x2622.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 402px) and (device-height: 874px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2622x1206.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 402px) and (device-height: 874px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1206x2622.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 402px) and (device-height: 874px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2622x1206.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 440px) and (device-height: 956px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-1320x2868.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 440px) and (device-height: 956px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-2868x1320.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 440px) and (device-height: 956px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)" href="./apple-splash-portrait-dark-1320x2868.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 440px) and (device-height: 956px) and (-webkit-device-pixel-ratio: 3) and (orientation: landscape)" href="./apple-splash-landscape-dark-2868x1320.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 320px) and (device-height: 568px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-640x1136.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 320px) and (device-height: 568px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-1136x640.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 320px) and (device-height: 568px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-640x1136.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 320px) and (device-height: 568px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-1136x640.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 375px) and (device-height: 667px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-750x1334.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 375px) and (device-height: 667px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-1334x750.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 375px) and (device-height: 667px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-750x1334.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 375px) and (device-height: 667px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-1334x750.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 820px) and (device-height: 1180px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-1640x2360.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 820px) and (device-height: 1180px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-2360x1640.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 820px) and (device-height: 1180px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-1640x2360.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 820px) and (device-height: 1180px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-2360x1640.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 1024px) and (device-height: 1366px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-2048x2732.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 1024px) and (device-height: 1366px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-2732x2048.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 1024px) and (device-height: 1366px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-2048x2732.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 1024px) and (device-height: 1366px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-2732x2048.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 834px) and (device-height: 1194px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-1668x2388.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 834px) and (device-height: 1194px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-2388x1668.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 834px) and (device-height: 1194px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-1668x2388.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 834px) and (device-height: 1194px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-2388x1668.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 744px) and (device-height: 1133px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-1488x2266.png">
<link rel="apple-touch-startup-image" media="screen and (device-width: 744px) and (device-height: 1133px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-2266x1488.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 744px) and (device-height: 1133px) and (-webkit-device-pixel-ratio: 2) and (orientation: portrait)" href="./apple-splash-portrait-dark-1488x2266.png">
<link rel="apple-touch-startup-image" media="screen and (prefers-color-scheme: dark) and (device-width: 744px) and (device-height: 1133px) and (-webkit-device-pixel-ratio: 2) and (orientation: landscape)" href="./apple-splash-landscape-dark-2266x1488.png">
[32m✔[39m Html Head Links generated
[35m◐[39m Generating PWA web manifest icons entry...
{
  "icons": [
    {
      "src": "pwa-64x64.png",
      "sizes": "64x64",
      "type": "image/png"
    },
    {
      "src": "pwa-192x192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "pwa-512x512.png",
      "sizes": "512x512",
      "type": "image/png"
    },
    {
      "src": "maskable-icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "maskable"
    }
  ]
}
[32m✔[39m PWA web manifest icons entry generated
[32m✔[39m PWA assets generated
[32mZero Config PWA Assets Generator v1.0.4[39m
[35m◐[39m Preparing to generate PWA assets...
[35m◐[39m Resolving instructions...
[32m✔[39m PWA assets ready to be generated, instructions resolved
[35m◐[39m Generating PWA assets from static/favicon-dark.svg image
[35m◐[39m Generating assets for static/favicon-dark.svg...
[32m✔[39m [32mGenerated ICO file: /build/source/ui/apps/chat/static/favicon-dark.ico[39m
[32m✔[39m Assets generated for static/favicon-dark.svg
[35m◐[39m Generating Html Head Links...
<link rel="icon" href="/favicon-dark.ico" sizes="48x48">
<link rel="icon" href="/favicon-dark.svg" sizes="any" type="image/svg+xml">
[32m✔[39m Html Head Links generated
[35m◐[39m Generating PWA web manifest icons entry...
{
  "icons": []
}
[32m✔[39m PWA web manifest icons entry generated
[32m✔[39m PWA assets generated
Circular mask: 0% padding, 85% scale, source=maskable-icon-512x512.png

✓ pwa-64x64.png → circle from maskable-icon-512x512.png, 0% padding (size=64, r=32, scale=85%, circleDiameter=64)
✓ pwa-192x192.png → circle from maskable-icon-512x512.png, 0% padding (size=192, r=96, scale=85%, circleDiameter=192)
✓ pwa-512x512.png → circle from maskable-icon-512x512.png, 0% padding (size=512, r=256, scale=85%, circleDiameter=512)

Unchanged:
  maskable-icon-512x512.png (1907 bytes)
  apple-touch-icon-180x180.png (445 bytes)
[36mvite v8.3.6 [32mbuilding ssr environment for production...[36m[39m
[2K
transforming (9) [2msrc/routes/+error.svelte[0m[2K
transforming (12) [2msrc/routes/(chat)/+page.svelte[0m[2K
transforming (56) [2msrc/lib/hooks/use-drop-import.svelte.ts[0m[2K
transforming (288) [2msrc/lib/utils/parse-exec-shell-error.ts[0m[2K
transforming (289) [2msrc/lib/utils/chat-template-thinking-detector.ts[0m[2K
transforming (295) [2m../../lib/ui/src/lib/components/ui/button/button.svelte[0m[2K
transforming (307) [2msrc/lib/components/app/settings/SettingsChatMobileHeader.svelte[0m[2K
transforming (315) [2msrc/lib/components/app/settings/SettingsSheet/SettingsSheet.svelte[0m[2K
transforming (324) [2msrc/lib/components/app/servers/ServerErrorSplash.svelte[0m[2K
transforming (337) [2msrc/lib/stores/models/index.svelte.ts[0m[2K
transforming (344) [2msrc/lib/stores/mcp/index.svelte.ts[0m[2K
transforming (351) [2msrc/lib/stores/agentic/index.svelte.ts[0m[2K
transforming (452) [2msrc/lib/components/app/content/MermaidPreview.svelte[0m[2K
transforming (466) [2msrc/lib/components/app/mcp/McpServerCard/McpServerCardCompact.svelte[0m[2K
transforming (476) [2msrc/lib/components/app/misc/GroupedList.svelte[0m[2K
transforming (480) [2msrc/lib/components/app/content/MarkdownContent/MarkdownContent.svelte[0m[2K
transforming (491) [2msrc/lib/components/app/models/ModelContext.svelte[0m[2K
transforming (501) [2msrc/lib/components/app/chat/ChatAttachments/ChatAttachmentsList/ChatAttachmentsList.svelte[0m[2K
transforming (513) [2msrc/lib/components/app/chat/ChatAttachments/ChatAttachmentsPreview/ChatAttachmentsPreview.svelte[0m[2K
transforming (518) [2msrc/lib/components/app/chat/ChatForm/ChatFormActions/ChatFormActionAdd/ChatFormActionAddToolsSubmenu.svelte[0m[2K
transforming (527) [2msrc/lib/components/app/chat/ChatForm/ChatFormInput/ChatFormInput.svelte[0m[2K
transforming (538) [2msrc/lib/components/app/chat/ChatForm/ChatFormPickers/ChatFormPickers.svelte[0m[2K
transforming (544) [2msrc/lib/components/app/chat/ChatMessages/ChatMessageAgentTrace.svelte[0m[2K
transforming (559) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageAssistant/ChatMessageAssistantStatistics.svelte[0m[2K
transforming (570) [2msrc/lib/components/app/chat/ChatScreen/ChatScreenServerError.svelte[0m[2K
transforming (578) [2msrc/lib/components/app/navigation/SidebarNavigation/SidebarNavigationConversationItem.svelte[0m[2K
transforming (591) [2msrc/lib/components/app/dialogs/DialogConfirmation.svelte[0m[2K
transforming (604) [2msrc/lib/components/app/dialogs/DialogImportConversationPreview.svelte[0m[2K
transforming (616) [2mnode_modules/mode-watcher/dist/without-transition.js[0m[2K
transforming (805) [2mnode_modules/mode-watcher/dist/components/mode-watcher-lite.svelte[0m[2K
transforming (814) [2msrc/lib/components/app/models/ModelsSelector/ModelsSelector.svelte[0m[2K
transforming (824) [2m../../lib/ui/src/lib/components/app/content/SyntaxHighlightedCode.svelte[0m[2K
transforming (839) [2m../../lib/ui/src/lib/components/ui/card/card-footer.svelte[0m[2K
transforming (854) [2msrc/lib/stores/models/status.svelte.ts[0m[2K
transforming (870) [2mnode_modules/bits-ui/dist/internal/attrs.js[0m[2K
transforming (976) [2msrc/lib/components/app/chat/ChatAttachments/ChatAttachmentsPreview/ChatAttachmentsPreviewCurrentItem/ChatAttachmentsPreviewCurrentItemVideo.svelte[0m[2K
transforming (994) [2msrc/lib/components/app/models/ModelsManager/ModelsManagerModelConfiguration/ModelsManagerModelConfiguration.svelte[0m[2K
transforming (1010) [2msrc/lib/components/app/navigation/SidebarNavigation/SidebarNavigationGroupSection.svelte[0m[2K
transforming (1049) [2m../../lib/ui/src/lib/components/ui/drawer/drawer-close.svelte[0m[2K
transforming (1090) [2m../../lib/ui/src/lib/components/app/sheets/SheetPages.svelte[0m[2K
transforming (1122) [2mnode_modules/bits-ui/dist/bits/menu/components/menu-group.svelte[0m[2K
transforming (1144) [2mnode_modules/bits-ui/dist/bits/menu/components/menu-sub-trigger.svelte[0m[2K
transforming (1175) [2mnode_modules/bits-ui/dist/bits/select/components/select-scroll-down-button.svelte[0m[2K
transforming (1201) [2m../../lib/ui/src/lib/components/voice/VoiceSpokenText.svelte[0m[2K
transforming (1235) [2mnode_modules/bits-ui/dist/bits/calendar/components/calendar-day.svelte[0m[2K
transforming (1264) [2mnode_modules/bits-ui/dist/bits/tabs/components/tabs-trigger.svelte[0m[2K
transforming (1289) [2mnode_modules/bits-ui/dist/bits/progress/components/progress.svelte[0m[2K
transforming (1321) [2mnode_modules/bits-ui/dist/bits/pin-input/usePasswordManager.svelte.js[0m[2K
transforming (1333) [2msrc/lib/hooks/use-chat-screen-file-upload.svelte.ts[0m[2K
transforming (1351) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/index.js[0m[2K
transforming (1353) [2mnode_modules/@sveltejs/kit/src/utils/streaming.js[0m[2K
transforming (1352) [2mnode_modules/@sveltejs/kit/src/utils/misc.js[0m[2K
transforming (2347) [2mnode_modules/@sveltejs/kit/src/runtime/props.svelte.js[0m[2K
transforming (3078) [2mnode_modules/@lucide/svelte/dist/icons/squares-intersect.js[0m[2K
transforming (3351) [2mnode_modules/@lucide/svelte/dist/icons/arrow-up-a-z.js[0m[2K
transforming (3350) [2mnode_modules/@lucide/svelte/dist/icons/between-horizontal-start.js[0m[2K
transforming (3352) [2mnode_modules/@lucide/svelte/dist/icons/between-horizontal-end.js[0m[2K
transforming (3582) [2mnode_modules/@lucide/svelte/dist/icons/a-arrow-down.svelte[0m[2K
transforming (3632) [2mnode_modules/@lucide/svelte/dist/icons/archive.svelte[0m[2K
transforming (3685) [2mnode_modules/@lucide/svelte/dist/icons/arrow-right-to-line.svelte[0m[2K
transforming (3744) [2mnode_modules/@lucide/svelte/dist/icons/bell-ring.svelte[0m[2K
transforming (3807) [2mnode_modules/@lucide/svelte/dist/icons/bookmark-minus.svelte[0m[2K
transforming (3870) [2mnode_modules/@lucide/svelte/dist/icons/candy-cane.svelte[0m[2K
transforming (3936) [2mnode_modules/@lucide/svelte/dist/icons/chevrons-down.svelte[0m[2K
transforming (4002) [2mnode_modules/@lucide/svelte/dist/icons/clipboard-paste.svelte[0m[2K
transforming (4069) [2mnode_modules/@lucide/svelte/dist/icons/contact-round.svelte[0m[2K
transforming (4138) [2mnode_modules/@lucide/svelte/dist/icons/divide.svelte[0m[2K
transforming (4204) [2mnode_modules/@lucide/svelte/dist/icons/file-braces.svelte[0m[2K
transforming (4251) [2mnode_modules/@lucide/svelte/dist/icons/fire-extinguisher.svelte[0m[2K
transforming (4302) [2mnode_modules/@lucide/svelte/dist/icons/folder-up.svelte[0m[2K
transforming (4350) [2mnode_modules/bits-ui/dist/internal/create-id.js[0m[2K
transforming (4351) [2mnode_modules/vaul-svelte/dist/index.js[0m[2K
transforming (4396) [2mnode_modules/@lucide/svelte/dist/icons/git-pull-request-create.svelte[0m[2K
transforming (4467) [2mnode_modules/@lucide/svelte/dist/icons/hospital.svelte[0m[2K
transforming (4537) [2mnode_modules/@lucide/svelte/dist/icons/layout-dashboard.svelte[0m[2K
transforming (4607) [2mnode_modules/@lucide/svelte/dist/icons/mail-x.svelte[0m[2K
transforming (4663) [2mnode_modules/@lucide/svelte/dist/icons/message-square-text.svelte[0m[2K
transforming (4727) [2mnode_modules/@lucide/svelte/dist/icons/move-up-right.svelte[0m[2K
transforming (4787) [2mnode_modules/@lucide/svelte/dist/icons/panel-top-bottom-dashed.svelte[0m[2K
transforming (4850) [2mnode_modules/@lucide/svelte/dist/icons/pocket-knife.svelte[0m[2K
transforming (4908) [2mnode_modules/@lucide/svelte/dist/icons/repeat.svelte[0m[2K
transforming (4979) [2mnode_modules/@lucide/svelte/dist/icons/send-to-back.svelte[0m[2K
transforming (5048) [2mnode_modules/@lucide/svelte/dist/icons/sparkle.svelte[0m[2K
transforming (5113) [2mnode_modules/@lucide/svelte/dist/icons/square-minus.svelte[0m[2K
transforming (5182) [2mnode_modules/@lucide/svelte/dist/icons/sun-medium.svelte[0m[2K
transforming (5231) [2mnode_modules/bits-ui/dist/bits/menu/menu.svelte.js[0m[2K
transforming (5233) [2mnode_modules/bits-ui/dist/bits/select/select.svelte.js[0m[2K
transforming (5238) [2mnode_modules/bits-ui/dist/bits/pagination/pagination.svelte.js[0m[2K
transforming (5244) [2mnode_modules/bits-ui/dist/internal/date-time/calendar-helpers.svelte.js[0m[2K
transforming (5253) [2mnode_modules/bits-ui/dist/bits/slider/slider.svelte.js[0m[2K
transforming (5257) [2mnode_modules/bits-ui/dist/bits/toggle-group/toggle-group.svelte.js[0m[2K
transforming (5271) [2mnode_modules/runed/dist/utilities/element-rect/element-rect.svelte.js[0m[2K
transforming (5306) [2mnode_modules/bits-ui/node_modules/runed/dist/utilities/scroll-state/scroll-state.svelte.js[0m[2K
transforming (5345) [2mnode_modules/svelte-sonner/node_modules/runed/dist/utilities/use-resize-observer/use-resize-observer.svelte.js[0m[2K
transforming (5348) [2mnode_modules/svelte/src/reactivity/create-subscriber.js[0m[2K
transforming (5349) [2mnode_modules/bits-ui/dist/bits/utilities/floating-layer/components/index.js[0m[2K
transforming (5390) [2mnode_modules/@lucide/svelte/dist/icons/text-wrap.svelte[0m[2K
transforming (5465) [2mnode_modules/@lucide/svelte/dist/icons/unfold-vertical.svelte[0m[2K
transforming (5535) [2mnode_modules/@lucide/svelte/dist/icons/watch.svelte[0m[2K
transforming (5591) [2msrc/lib/components/app/models/ModelsManager/ModelsManagerQuantRow.svelte[0m[2K
transforming (5644) [2mnode_modules/bits-ui/dist/bits/scroll-area/components/scroll-area-scrollbar-scroll.svelte[0m[2K
transforming (5668) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageToolCall/ChatMessageToolCallBlockDefault.svelte[0m[2K
transforming (5676) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageToolCall/ChatMessageToolCallBlockSearchResults.svelte[0m[2K
transforming (5695) [2msrc/lib/components/app/models/discover/ModelsDiscoverDetails/ModelsDiscoverChatTemplateDialog.svelte[0m[2K
transforming (5782) [2mnode_modules/bits-ui/dist/internal/floating-svelte/use-floating.svelte.js[0m[2K
transforming (5813) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/utilities/use-event-listener/use-event-listener.svelte.js[0m[2K
transforming (5833) [2mnode_modules/bits-ui/dist/bits/scroll-area/components/scroll-area-scrollbar-y.svelte[0m[2K
transforming (5855) [2mnode_modules/mode-watcher/node_modules/svelte-toolbelt/node_modules/runed/dist/utilities/watch/watch.svelte.js[0m[2K
transforming (5874) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/internal/configurable-globals.js[0m[2K
transforming (5873) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/internal/utils/get.js[0m[2K
transforming (5875) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/internal/utils/sleep.js[0m[2K
transforming (5917) [2mnode_modules/bits-ui/dist/bits/scroll-area/components/scroll-area-scrollbar-shared.svelte[0m[2K
transforming (5971) [2mnode_modules/vaul-svelte/node_modules/runed/dist/utilities/state-history/state-history.svelte.js[0m[2K
transforming (5994) [2mnode_modules/vaul-svelte/node_modules/runed/dist/utilities/extract/extract.svelte.js[0m[2K
[32m✓[0m 5995 modules transformed.
[2K
rendering chunks (1)...[2K
rendering chunks (2)...[2K
rendering chunks (3)...[2K
rendering chunks (4)...[2K
rendering chunks (5)...[2K
rendering chunks (6)...[2K
rendering chunks (7)...[2K
rendering chunks (8)...[2K
rendering chunks (9)...[2K
rendering chunks (10)...[2K
rendering chunks (11)...[2K
rendering chunks (12)...[2K
rendering chunks (13)...[2K
rendering chunks (14)...[2K
rendering chunks (15)...[2K
rendering chunks (16)...[2K
rendering chunks (17)...[2K
rendering chunks (18)...[2K
rendering chunks (19)...[2K
rendering chunks (20)...[2K
rendering chunks (21)...[2K
rendering chunks (22)...[2K
rendering chunks (23)...[2K
rendering chunks (24)...[2K
rendering chunks (25)...[2K
computing gzip size...
[2K
[2m.svelte-kit/output/server/[0m[32m.vite/manifest.json                                [0m[1;2m    7.27 kB[0m[2m │ gzip:   1.02 kB[0m
[2m.svelte-kit/output/server/[0m[32m_app/immutable/assets/LlamaMono.7z2dnkpH.woff2     [0m[1;2m   76.89 kB[0m
[2m.svelte-kit/output/server/[0m[32m_app/immutable/assets/LlamaSans.C2rXtH67.woff2     [0m[1;2m   79.22 kB[0m
[2m.svelte-kit/output/server/[0m[32m_app/immutable/assets/pdf.worker.min.DbR_HJhJ.mjs  [0m[1;2m1,037.15 kB[0m
[2m.svelte-kit/output/server/[0m[35m_app/immutable/assets/_layout.CsLnq9Yp.css         [0m[1;2m  260.16 kB[0m[2m │ gzip:  39.82 kB[0m
[2m.svelte-kit/output/server/[0m[35m_app/immutable/assets/app.D-od_x3T.css             [0m[1;2m  401.50 kB[0m[2m │ gzip: 271.18 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/lowlight-core.js                            [0m[1;2m    0.03 kB[0m[2m │ gzip:   0.05 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/(chat)/_page.ts.js                   [0m[1;2m    0.12 kB[0m[2m │ gzip:   0.13 kB[0m[2m │ map:     0.37 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/models/_page.ts.js                   [0m[1;2m    0.12 kB[0m[2m │ gzip:   0.13 kB[0m[2m │ map:     0.37 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/settings/_page.ts.js                 [0m[1;2m    0.12 kB[0m[2m │ gzip:   0.13 kB[0m[2m │ map:     0.37 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/(chat)/chat/_id_/_page.ts.js         [0m[1;2m    0.12 kB[0m[2m │ gzip:   0.13 kB[0m[2m │ map:     0.39 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/rolldown-runtime.js                         [0m[1;2m    0.15 kB[0m[2m │ gzip:   0.15 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/init.js                                     [0m[1;2m    0.16 kB[0m[2m │ gzip:   0.15 kB[0m[2m │ map:     2.41 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/functions.js                                [0m[1;2m    0.16 kB[0m[2m │ gzip:   0.15 kB[0m[2m │ map:     0.90 kB[0m
[2m.svelte-kit/output/server/[0m[36menv.js                                             [0m[1;2m    0.17 kB[0m[2m │ gzip:   0.15 kB[0m[2m │ map:     0.64 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/(chat)/_page.svelte.js               [0m[1;2m    0.65 kB[0m[2m │ gzip:   0.39 kB[0m[2m │ map:     3.83 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/(chat)/_layout.svelte.js             [0m[1;2m    0.66 kB[0m[2m │ gzip:   0.40 kB[0m[2m │ map:     1.91 kB[0m
[2m.svelte-kit/output/server/[0m[36mindex.js                                           [0m[1;2m    0.68 kB[0m[2m │ gzip:   0.42 kB[0m[2m │ map:     3.62 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/(chat)/chat/_id_/_page.svelte.js     [0m[1;2m    0.78 kB[0m[2m │ gzip:   0.47 kB[0m[2m │ map:     5.62 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/settings/_page.svelte.js             [0m[1;2m    0.98 kB[0m[2m │ gzip:   0.55 kB[0m[2m │ map:     1.72 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/search/_page.svelte.js               [0m[1;2m    1.17 kB[0m[2m │ gzip:   0.69 kB[0m[2m │ map:     3.76 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/_error.svelte.js                     [0m[1;2m    1.65 kB[0m[2m │ gzip:   0.88 kB[0m[2m │ map:     3.37 kB[0m
[2m.svelte-kit/output/server/[0m[36mremote-entry.js                                    [0m[1;2m   13.67 kB[0m[2m │ gzip:   4.77 kB[0m[2m │ map:    92.33 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/_layout.svelte.js                    [0m[1;2m   28.83 kB[0m[2m │ gzip:   9.80 kB[0m[2m │ map:   146.49 kB[0m
[2m.svelte-kit/output/server/[0m[36mentries/pages/models/_page.svelte.js               [0m[1;2m   30.00 kB[0m[2m │ gzip:   9.19 kB[0m[2m │ map:    94.10 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/internal.js                                 [0m[1;2m   32.90 kB[0m[2m │ gzip:  11.94 kB[0m[2m │ map:   227.97 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/navigation.js                               [0m[1;2m   35.38 kB[0m[2m │ gzip:  14.14 kB[0m[2m │ map:   372.66 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/instance.js                                 [0m[1;2m   40.46 kB[0m[2m │ gzip:  14.94 kB[0m[2m │ map:   214.81 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/version.svelte.js                           [0m[1;2m  309.13 kB[0m[2m │ gzip: 100.41 kB[0m[2m │ map: 1,510.84 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/_virtual_nerdamer.js                        [0m[1;2m  483.95 kB[0m[2m │ gzip: 176.81 kB[0m
[2m.svelte-kit/output/server/[0m[36mchunks/app.js                                      [0m[1;2m1,101.22 kB[0m[2m │ gzip: 277.62 kB[0m[2m │ map: 4,125.37 kB[0m

[2K[1G[33m[33m[INEFFECTIVE_DYNAMIC_IMPORT] [0msrc/lib/services/database.service.ts is dynamically imported by src/lib/services/migration.service.ts but also statically imported by src/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessage.svelte, src/lib/services/conversation-search.service.ts, src/lib/services/index.ts, src/lib/services/search-chats.service.ts, src/lib/stores/chat/flows.svelte.ts, ..., dynamic import will not move module into another chunk.
[39m
[32m✓ built in 13.99s[39m
Analysing routes
Building app
[36mvite v8.3.6 [32mbuilding client environment for production...[36m[39m
[2K
transforming (29) [2msrc/routes/(chat)/+page.svelte[0m[2K
transforming (60) [2msrc/lib/components/app/models/ModelsManager/ModelsManager.svelte[0m[2K
transforming (312) [2msrc/lib/stores/settings/index.svelte.ts[0m[2K
transforming (320) [2msrc/lib/stores/models/index.svelte.ts[0m[2K
transforming (325) [2msrc/lib/stores/chat/index.svelte.ts[0m[2K
transforming (362) [2msrc/lib/components/app/settings/SettingsChat/SettingsChatImportExportTab.svelte[0m[2K
transforming (372) [2msrc/lib/components/app/settings/SettingsSheet/SettingsSheet.svelte[0m[2K
transforming (380) [2msrc/lib/components/app/settings/SettingsMcpServers.svelte[0m[2K
transforming (430) [2mnode_modules/mode-watcher/dist/theme-state.svelte.js[0m[2K
transforming (517) [2msrc/lib/components/app/misc/ConversationSelection.svelte[0m[2K
transforming (536) [2msrc/lib/components/app/navigation/DropdownMenuSearchable.svelte[0m[2K
transforming (547) [2msrc/lib/components/app/navigation/SidebarNavigation/SidebarNavigationSelectionBar.svelte[0m[2K
transforming (559) [2msrc/lib/components/app/content/MarkdownEditor/MarkdownEditor.svelte[0m[2K
transforming (568) [2msrc/lib/components/app/mcp/McpServerForm.svelte[0m[2K
transforming (584) [2msrc/lib/components/app/dialogs/DialogMcpServerAddNew.svelte[0m[2K
transforming (599) [2msrc/lib/components/app/dialogs/DialogEmptyFileAlert.svelte[0m[2K
transforming (611) [2msrc/lib/components/app/chat/ChatAttachments/ChatAttachmentsList/ChatAttachmentsListItem/ChatAttachmentsListItemThumbnailFile.svelte[0m[2K
transforming (623) [2msrc/lib/components/app/chat/ChatForm/ChatForm.svelte[0m[2K
transforming (634) [2msrc/lib/components/app/chat/ChatForm/ChatFormInput/ChatFormInput.svelte[0m[2K
transforming (640) [2msrc/lib/components/app/chat/ChatForm/ChatFormPickers/ChatFormPicker/ChatFormPickerItemHeader.svelte[0m[2K
transforming (649) [2msrc/lib/components/app/chat/ChatForm/ChatFormPickers/ChatFormPicker/ChatFormPickerList.svelte[0m[2K
transforming (653) [2msrc/lib/components/app/chat/ChatMessages/ChatMessageActions/ChatMessageContextMenu.svelte[0m[2K
transforming (664) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageCompaction.svelte[0m[2K
transforming (675) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageSystem/ChatMessageSystem.svelte[0m[2K
transforming (683) [2msrc/lib/components/app/models/ModelsManager/ModelsManagerModelsTable.svelte[0m[2K
transforming (792) [2msrc/lib/stores/agentic-mode.svelte.ts[0m[2K
transforming (799) [2msrc/lib/stores/chat/flows.svelte.ts[0m[2K
transforming (804) [2mnode_modules/bits-ui/dist/bits/utilities/is-using-keyboard/is-using-keyboard.svelte.js[0m[2K
transforming (866) [2mnode_modules/svelte-sonner/dist/icons/SuccessIcon.svelte[0m[2K
transforming (875) [2m../../lib/ui/src/lib/components/models/ModelCard.svelte[0m[2K
transforming (884) [2m../../lib/ui/src/lib/components/models/ModelQuantChip.svelte[0m[2K
transforming (891) [2msrc/lib/components/app/models/ModelsSelector/ModelsSelectorSheet.svelte[0m[2K
transforming (909) [2mnode_modules/mode-watcher/node_modules/svelte-toolbelt/dist/utils/on-destroy-effect.svelte.js[0m[2K
transforming (912) [2msrc/lib/utils/cap-img-size.ts[0m[2K
transforming (915) [2mnode_modules/@lucide/svelte/dist/icons/eye.svelte[0m[2K
transforming (956) [2m../../lib/ui/src/lib/components/voice/VoiceWaveform.svelte[0m[2K
transforming (1052) [2mnode_modules/bits-ui/dist/bits/label/exports.js[0m[2K
transforming (1113) [2msrc/lib/components/app/chat/ChatAttachments/ChatAttachmentsPreview/ChatAttachmentsPreviewCurrentItem/ChatAttachmentsPreviewCurrentItemText.svelte[0m[2K
transforming (1127) [2msrc/lib/components/app/content/MentionBadge.svelte[0m[2K
transforming (1137) [2msrc/lib/components/app/chat/ChatForm/ChatFormContextGauge/ContextGaugeDial.svelte[0m[2K
transforming (1159) [2msrc/lib/hooks/use-chat-form-expansion.svelte.ts[0m[2K
transforming (1172) [2mnode_modules/svelte-toolbelt/dist/utils/dom-context.svelte.js[0m[2K
transforming (1193) [2m../../lib/ui/src/lib/components/ui/card/card-header.svelte[0m[2K
transforming (1203) [2m../../lib/ui/src/lib/components/ui/select/select-content.svelte[0m[2K
transforming (1229) [2m../../lib/ui/src/lib/components/ui/alert-dialog/alert-dialog-description.svelte[0m[2K
transforming (1255) [2msrc/lib/components/app/models/ModelsManager/ModelsManagerTableToolbar.svelte[0m[2K
transforming (1276) [2msrc/lib/utils/webp-to-png.ts[0m[2K
transforming (1492) [2mnode_modules/highlight.js/es/languages/lasso.js[0m[2K
transforming (1529) [2msrc/lib/components/app/models/ModelsSelector/ModelsSelectorReasoning.svelte[0m[2K
transforming (1547) [2mnode_modules/runed/dist/utilities/persisted-state/persisted-state.svelte.js[0m[2K
transforming (1557) [2msrc/lib/components/app/content/MarkdownContent/plugins/rehype/mermaid-pre.ts[0m[2K
transforming (1581) [2mnode_modules/bits-ui/dist/bits/alert-dialog/components/alert-dialog-action.svelte[0m[2K
transforming (1597) [2mnode_modules/bits-ui/dist/bits/command/components/command-separator.svelte[0m[2K
transforming (1610) [2mnode_modules/bits-ui/dist/bits/calendar/components/calendar-grid-head.svelte[0m[2K
transforming (1620) [2mnode_modules/bits-ui/dist/bits/link-preview/components/link-preview-content-static.svelte[0m[2K
transforming (1634) [2mnode_modules/bits-ui/dist/bits/rating-group/components/rating-group.svelte[0m[2K
transforming (1644) [2mnode_modules/bits-ui/dist/bits/pin-input/components/pin-input.svelte[0m[2K
transforming (1661) [2mnode_modules/bits-ui/dist/bits/date-field/components/date-field-input.svelte[0m[2K
transforming (1678) [2mnode_modules/bits-ui/dist/bits/context-menu/components/context-menu-content.svelte[0m[2K
transforming (1686) [2mnode_modules/bits-ui/dist/bits/date-picker/components/date-picker-calendar.svelte[0m[2K
transforming (1698) [2mnode_modules/bits-ui/dist/bits/range-calendar/components/range-calendar-cell.svelte[0m[2K
transforming (1707) [2mnode_modules/bits-ui/dist/bits/pagination/components/pagination-page.svelte[0m[2K
transforming (1723) [2mnode_modules/bits-ui/dist/bits/toolbar/components/toolbar-group-item.svelte[0m[2K
transforming (1741) [2mnode_modules/bits-ui/dist/bits/select/components/select-content-static.svelte[0m[2K
transforming (1784) [2m../../lib/ui/src/lib/components/ui/dialog/dialog-content.svelte[0m[2K
transforming (1814) [2mnode_modules/@lucide/svelte/dist/icons/zoom-in.js[0m[2K
transforming (1823) [2mnode_modules/@lucide/svelte/dist/icons/alarm-clock-plus.svelte[0m[2K
transforming (1860) [2mnode_modules/@lucide/svelte/dist/icons/aperture.svelte[0m[2K
transforming (1907) [2mnode_modules/@lucide/svelte/dist/icons/bell-ring.svelte[0m[2K
transforming (1961) [2mnode_modules/@lucide/svelte/dist/icons/backpack.svelte[0m[2K
transforming (2019) [2mnode_modules/@lucide/svelte/dist/icons/bridge.svelte[0m[2K
transforming (2071) [2mnode_modules/@lucide/svelte/dist/icons/can.svelte[0m[2K
transforming (2126) [2mnode_modules/@lucide/svelte/dist/icons/carton.svelte[0m[2K
transforming (2183) [2mnode_modules/@lucide/svelte/dist/icons/chevrons-right.svelte[0m[2K
transforming (2244) [2mnode_modules/@lucide/svelte/dist/icons/copyleft.svelte[0m[2K
transforming (2293) [2mnode_modules/@lucide/svelte/dist/icons/clock-12.svelte[0m[2K
transforming (2333) [2mnode_modules/@lucide/svelte/dist/icons/circle-arrow-right.svelte[0m[2K
transforming (2385) [2mnode_modules/@lucide/svelte/dist/icons/file-digit.svelte[0m[2K
transforming (2444) [2mnode_modules/@lucide/svelte/dist/icons/dna-off.svelte[0m[2K
transforming (2496) [2mnode_modules/@lucide/svelte/dist/icons/folder-kanban.svelte[0m[2K
transforming (2546) [2mnode_modules/@lucide/svelte/dist/icons/form.svelte[0m[2K
transforming (2599) [2mnode_modules/@lucide/svelte/dist/icons/graduation-cap.svelte[0m[2K
transforming (2655) [2mnode_modules/@lucide/svelte/dist/icons/highlighter.svelte[0m[2K
transforming (2715) [2mnode_modules/@lucide/svelte/dist/icons/metronome.svelte[0m[2K
transforming (2771) [2mnode_modules/@lucide/svelte/dist/icons/notepad-text.svelte[0m[2K
transforming (2812) [2msrc/lib/hooks/use-keyboard-inset.svelte.ts[0m[2K
transforming (3099) [2mnode_modules/@lucide/svelte/dist/icons/package-x.svelte[0m[2K
transforming (3152) [2mnode_modules/@lucide/svelte/dist/icons/phone-outgoing.svelte[0m[2K
transforming (3204) [2mnode_modules/@lucide/svelte/dist/icons/inbox.svelte[0m[2K
transforming (3249) [2mnode_modules/@lucide/svelte/dist/icons/layout-dashboard.svelte[0m[2K
transforming (3292) [2mnode_modules/@lucide/svelte/dist/icons/list-todo.svelte[0m[2K
transforming (3347) [2mnode_modules/@lucide/svelte/dist/icons/rewind.svelte[0m[2K
transforming (3394) [2mnode_modules/@lucide/svelte/dist/icons/recycle.svelte[0m[2K
transforming (3443) [2mnode_modules/@lucide/svelte/dist/icons/scissors-line-dashed.svelte[0m[2K
transforming (3493) [2mnode_modules/@lucide/svelte/dist/icons/map-pin-x.svelte[0m[2K
transforming (3555) [2mnode_modules/@lucide/svelte/dist/icons/square-arrow-down-right.svelte[0m[2K
transforming (3614) [2mnode_modules/@lucide/svelte/dist/icons/square-check-big.svelte[0m[2K
transforming (3677) [2mnode_modules/@lucide/svelte/dist/icons/tablets.svelte[0m[2K
transforming (3740) [2mnode_modules/@lucide/svelte/dist/icons/tractor.svelte[0m[2K
transforming (3786) [2mnode_modules/svelte-sonner/node_modules/runed/dist/utilities/is-idle/is-idle.svelte.js[0m[2K
transforming (3813) [2mnode_modules/@lucide/svelte/dist/icons/a-large-small.js[0m[2K
transforming (3815) [2mnode_modules/@lucide/svelte/dist/icons/a-arrow-up.js[0m[2K
transforming (3814) [2mnode_modules/@lucide/svelte/dist/icons/a-arrow-down.js[0m[2K
transforming (4658) [2mnode_modules/@lucide/svelte/dist/icons/tv-minimal-play.svelte[0m[2K
transforming (4713) [2mnode_modules/@lucide/svelte/dist/icons/wallet-cards.svelte[0m[2K
transforming (4769) [2mnode_modules/@lucide/svelte/dist/icons/zodiac-sagittarius.svelte[0m[2K
transforming (4789) [2msrc/lib/components/app/models/discover/ModelsDiscoverDetails/ModelsDiscoverDetails.svelte[0m[2K
transforming (4802) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageToolCall/ChatMessageToolCallBlockExecShellCommand.svelte[0m[2K
transforming (4811) [2mnode_modules/@lucide/svelte/dist/icons/map-pin-check.js[0m[2K
transforming (4813) [2mnode_modules/@lucide/svelte/dist/icons/map-pin-house.js[0m[2K
transforming (4812) [2mnode_modules/@lucide/svelte/dist/icons/map-pin-check-inside.js[0m[2K
transforming (5750) [2mnode_modules/bits-ui/node_modules/runed/dist/utilities/extract/index.js[0m[2K
transforming (5751) [2mnode_modules/bits-ui/node_modules/runed/dist/utilities/animation-frames/index.js[0m[2K
transforming (5749) [2mnode_modules/bits-ui/node_modules/runed/dist/utilities/debounced/index.js[0m[2K
transforming (5817) [2mnode_modules/runed/dist/utilities/extract/extract.svelte.js[0m[2K
transforming (5823) [2mnode_modules/bits-ui/dist/bits/link-preview/link-preview.svelte.js[0m[2K
transforming (5831) [2mnode_modules/bits-ui/dist/bits/menubar/menubar.svelte.js[0m[2K
transforming (5838) [2mnode_modules/bits-ui/dist/bits/command/command.svelte.js[0m[2K
transforming (5844) [2mnode_modules/bits-ui/dist/bits/navigation-menu/navigation-menu.svelte.js[0m[2K
transforming (5847) [2mnode_modules/bits-ui/dist/bits/date-field/date-field.svelte.js[0m[2K
transforming (5849) [2mnode_modules/bits-ui/dist/bits/time-field/time-field.svelte.js[0m[2K
transforming (5855) [2mnode_modules/bits-ui/dist/bits/utilities/escape-layer/escape-layer.svelte[0m[2K
transforming (5890) [2mnode_modules/bits-ui/dist/bits/accordion/accordion.svelte.js[0m[2K
transforming (5893) [2mnode_modules/bits-ui/dist/bits/switch/components/switch-input.svelte[0m[2K
transforming (5933) [2mnode_modules/zod/v3/index.js[0m[2K
transforming (5937) [2msrc/lib/components/app/models/discover/ModelsDiscoverDetails/ModelsDiscoverDetailsDownloadOptions/ModelsDiscoverDetailsDownloadOptionsDraftDownloadButton.svelte[0m[2K
transforming (5948) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageToolCall/parsers/read-media.ts[0m[2K
transforming (5949) [2msrc/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessageToolCall/parsers/grep-search.ts[0m[2K
transforming (6073) [2mnode_modules/bits-ui/node_modules/runed/dist/utilities/is-document-visible/is-document-visible.svelte.js[0m[2K
transforming (6103) [2mnode_modules/mode-watcher/node_modules/svelte-toolbelt/node_modules/runed/dist/utilities/use-mutation-observer/use-mutation-observer.svelte.js[0m[2K
transforming (6126) [2mnode_modules/mdast-util-from-markdown/index.js[0m[2K
transforming (6127) [2mnode_modules/mdast-util-to-markdown/index.js[0m[2K
transforming (6305) [2mnode_modules/svelte-toolbelt/node_modules/runed/dist/utilities/use-intersection-observer/use-intersection-observer.svelte.js[0m[2K
transforming (6323) [2m../../lib/ui/src/lib/components/ui/toggle-group/toggle-group.svelte[0m[2K
transforming (6516) [2mnode_modules/bits-ui/dist/bits/scroll-area/components/scroll-area-scrollbar-shared.svelte[0m[2K
transforming (6694) [2m../../lib/ui/src/lib/components/ui/toggle/toggle.svelte[0m[2K
transforming (6777) [2mnode_modules/vaul-svelte/node_modules/runed/dist/internal/configurable-globals.js[0m[2K
transforming (6776) [2mnode_modules/stringify-entities/lib/constant/dangerous.js[0m[2K
[32m✓[0m 6788 modules transformed.
[2K
rendering chunks (1)...[2K
rendering chunks (2)...[2K
rendering chunks (3)...[2K
rendering chunks (4)...[2K
rendering chunks (5)...[2K
rendering chunks (6)...[2K
rendering chunks (7)...[2K
rendering chunks (8)...[2K
rendering chunks (9)...[2K
rendering chunks (10)...[2K
rendering chunks (11)...[2K
rendering chunks (12)...[2K
rendering chunks (13)...[2K
rendering chunks (14)...[2K
rendering chunks (15)...[2K
rendering chunks (16)...[2K
rendering chunks (17)...[2K
rendering chunks (18)...[2K
rendering chunks (19)...[2K
rendering chunks (20)...[2K
rendering chunks (21)...[2K
rendering chunks (22)...[2K
rendering chunks (23)...[2K
rendering chunks (24)...[2K
rendering chunks (25)...[2K
rendering chunks (26)...[2K
rendering chunks (27)...[2K
rendering chunks (28)...[2K
rendering chunks (29)...[2K
rendering chunks (30)...[2K
rendering chunks (31)...[2K
rendering chunks (32)...[2K
rendering chunks (33)...[2K
rendering chunks (34)...[2K
rendering chunks (35)...[2K
rendering chunks (36)...[2K
rendering chunks (37)...[2K
rendering chunks (38)...[2K
rendering chunks (39)...[2K
rendering chunks (40)...[2K
rendering chunks (41)...[2K
rendering chunks (42)...[2K
rendering chunks (43)...[2K
rendering chunks (44)...[2K
rendering chunks (45)...[2K
rendering chunks (46)...[2K
rendering chunks (47)...[2K
rendering chunks (48)...[2K
rendering chunks (49)...[2K
rendering chunks (50)...[2K
rendering chunks (51)...[2K
rendering chunks (52)...[2K
rendering chunks (53)...[2K
rendering chunks (54)...[2K
rendering chunks (55)...[2K
rendering chunks (56)...[2K
rendering chunks (57)...[2K
rendering chunks (58)...[2K
rendering chunks (59)...[2K
rendering chunks (60)...[2K
rendering chunks (61)...[2K
rendering chunks (62)...[2K
rendering chunks (63)...[2K
rendering chunks (64)...[2K
rendering chunks (65)...[2K
rendering chunks (66)...[2K
rendering chunks (67)...[2K
rendering chunks (68)...[2K
rendering chunks (69)...[2K
rendering chunks (70)...[2K
rendering chunks (71)...[2K
rendering chunks (72)...[2K
rendering chunks (73)...[2K
rendering chunks (74)...[2K
rendering chunks (75)...[2K
rendering chunks (76)...[2K
rendering chunks (77)...[2K
rendering chunks (78)...[2K
rendering chunks (79)...[2K
rendering chunks (80)...[2K
rendering chunks (81)...[2K
rendering chunks (82)...[2K
rendering chunks (83)...[2K
rendering chunks (84)...[2K
rendering chunks (85)...[2K
rendering chunks (86)...[2K
rendering chunks (87)...[2K
rendering chunks (88)...[2K
rendering chunks (89)...[2K
rendering chunks (90)...[2K
rendering chunks (91)...[2K
rendering chunks (92)...[2K
rendering chunks (93)...[2K
rendering chunks (94)...[2K
rendering chunks (95)...[2K
rendering chunks (96)...[2K
rendering chunks (97)...[2K
rendering chunks (98)...[2K
rendering chunks (99)...[2K
rendering chunks (100)...[2K
rendering chunks (101)...[2K
rendering chunks (102)...[2K
rendering chunks (103)...[2K
rendering chunks (104)...[2K
rendering chunks (105)...[2K
rendering chunks (106)...[2K
rendering chunks (107)...[2K
rendering chunks (108)...[2K
rendering chunks (109)...[2K
rendering chunks (110)...[2K
rendering chunks (111)...[2K
rendering chunks (112)...[2K
rendering chunks (113)...[2K
rendering chunks (114)...[2K
rendering chunks (115)...[2K
rendering chunks (116)...[2K
rendering chunks (117)...[2K
rendering chunks (118)...[2K
rendering chunks (119)...[2K
rendering chunks (120)...[2K
rendering chunks (121)...[2K
rendering chunks (122)...[2K
rendering chunks (123)...[2K
rendering chunks (124)...[2K
rendering chunks (125)...[2K
rendering chunks (126)...[2K
rendering chunks (127)...[2K
rendering chunks (128)...[2K
rendering chunks (129)...[2K
rendering chunks (130)...[2K
rendering chunks (131)...[2K
rendering chunks (132)...[2K
rendering chunks (133)...[2K
rendering chunks (134)...[2K
rendering chunks (135)...[2K
rendering chunks (136)...[2K
rendering chunks (137)...[2K
rendering chunks (138)...[2K
rendering chunks (139)...[2K
rendering chunks (140)...[2K
rendering chunks (141)...[2K
rendering chunks (142)...[2K
rendering chunks (143)...[2K
rendering chunks (144)...[2K
rendering chunks (145)...[2K
rendering chunks (146)...[2K
rendering chunks (147)...[2K
rendering chunks (148)...[2K
rendering chunks (149)...[2K
rendering chunks (150)...[2K
rendering chunks (151)...[2K
rendering chunks (152)...[2K
rendering chunks (153)...[2K
rendering chunks (154)...[2K
rendering chunks (155)...[2K
rendering chunks (156)...[2K
rendering chunks (157)...[2K
rendering chunks (158)...[2K
rendering chunks (159)...[2K
rendering chunks (160)...[2K
rendering chunks (161)...[2K
rendering chunks (162)...[2K
rendering chunks (163)...[2K
rendering chunks (164)...[2K
rendering chunks (165)...[2K
rendering chunks (166)...[2K
rendering chunks (167)...[2K
rendering chunks (168)...[2K
rendering chunks (169)...[2K
rendering chunks (170)...[2K
rendering chunks (171)...[2K
rendering chunks (172)...[2K
rendering chunks (173)...[2K
rendering chunks (174)...[2K
rendering chunks (175)...[2K
rendering chunks (176)...[2K
rendering chunks (177)...[2K
rendering chunks (178)...[2K
rendering chunks (179)...[2K
rendering chunks (180)...[2K
rendering chunks (181)...[2K
rendering chunks (182)...[2K
rendering chunks (183)...[2K
rendering chunks (184)...[2K
rendering chunks (185)...[2K
rendering chunks (186)...[2K
rendering chunks (187)...[2K
rendering chunks (188)...[2K
rendering chunks (189)...[2K
rendering chunks (190)...[2K
rendering chunks (191)...[2K
rendering chunks (192)...[2K
rendering chunks (193)...[2K
rendering chunks (194)...[2K
rendering chunks (195)...[2K
rendering chunks (196)...[2K
rendering chunks (197)...[2K
rendering chunks (198)...[2K
rendering chunks (199)...[2K
rendering chunks (200)...[2K
rendering chunks (201)...[2K
rendering chunks (202)...[2K
rendering chunks (203)...[2K
rendering chunks (204)...[2K
rendering chunks (205)...[2K
rendering chunks (206)...[2K
rendering chunks (207)...[2K
rendering chunks (208)...[2K
rendering chunks (209)...[2K
rendering chunks (210)...[2K
rendering chunks (211)...[2K
rendering chunks (212)...[2K
rendering chunks (213)...[2K
rendering chunks (214)...[2K
rendering chunks (215)...[2K
rendering chunks (216)...[2K
rendering chunks (217)...[2K
rendering chunks (218)...[2K
computing gzip size...
[2K
[2m.svelte-kit/output/client/[0m[32m_app/version.json                                  [0m[1;2m    0.02 kB[0m[2m │ gzip:   0.04 kB[0m
[2m.svelte-kit/output/client/[0m[32mmanifest.webmanifest                               [0m[1;2m    0.52 kB[0m
[2m.svelte-kit/output/client/[0m[32m.vite/manifest.json                                [0m[1;2m   62.42 kB[0m[2m │ gzip:   6.60 kB[0m
[2m.svelte-kit/output/client/[0m[32m_app/immutable/assets/LlamaMono.7z2dnkpH.woff2     [0m[1;2m   76.89 kB[0m
[2m.svelte-kit/output/client/[0m[32m_app/immutable/assets/LlamaSans.C2rXtH67.woff2     [0m[1;2m   79.22 kB[0m
[2m.svelte-kit/output/client/[0m[32m_app/immutable/assets/nerdamer.Cl-GVG6T.js         [0m[1;2m  483.43 kB[0m
[2m.svelte-kit/output/client/[0m[32m_app/immutable/assets/pdf.worker.min.DbR_HJhJ.mjs  [0m[1;2m1,037.15 kB[0m
[2m.svelte-kit/output/client/[0m[35m_app/immutable/assets/0.CsLnq9Yp.css               [0m[1;2m  260.16 kB[0m[2m │ gzip:  39.82 kB[0m
[2m.svelte-kit/output/client/[0m[35m_app/immutable/assets/app.D-od_x3T.css             [0m[1;2m  401.50 kB[0m[2m │ gzip: 271.18 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Bz9WErDY.js                  [0m[1;2m    0.05 kB[0m[2m │ gzip:   0.06 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/entry/payload.DSmR2FwN.js           [0m[1;2m    0.06 kB[0m[2m │ gzip:   0.07 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/YB8mb-y7.js                  [0m[1;2m    0.10 kB[0m[2m │ gzip:   0.11 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CxTKDHeA.js                  [0m[1;2m    0.11 kB[0m[2m │ gzip:   0.12 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DQKGwi3G.js                  [0m[1;2m    0.14 kB[0m[2m │ gzip:   0.13 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/aHBM9jLK.js                  [0m[1;2m    0.16 kB[0m[2m │ gzip:   0.16 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DptdJbGO.js                  [0m[1;2m    0.18 kB[0m[2m │ gzip:   0.17 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Hj_vmM07.js                  [0m[1;2m    0.19 kB[0m[2m │ gzip:   0.17 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dg6dmf5K.js                  [0m[1;2m    0.21 kB[0m[2m │ gzip:   0.17 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D5uGO-jm.js                  [0m[1;2m    0.21 kB[0m[2m │ gzip:   0.18 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Vgr6fxPS.js                  [0m[1;2m    0.21 kB[0m[2m │ gzip:   0.18 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/nSe0mzJm.js                  [0m[1;2m    0.22 kB[0m[2m │ gzip:   0.20 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CWGByNpv.js                  [0m[1;2m    0.25 kB[0m[2m │ gzip:   0.20 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/tYyfRjr6.js                  [0m[1;2m    0.27 kB[0m[2m │ gzip:   0.20 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BmerogBf.js                  [0m[1;2m    0.36 kB[0m[2m │ gzip:   0.26 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BSf_7YOu.js                  [0m[1;2m    0.37 kB[0m[2m │ gzip:   0.21 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/NqH9ctA4.js                  [0m[1;2m    0.37 kB[0m[2m │ gzip:   0.26 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C0zufGsU.js                  [0m[1;2m    0.40 kB[0m[2m │ gzip:   0.31 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/8u8Pml-P.js                  [0m[1;2m    0.41 kB[0m[2m │ gzip:   0.24 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/YlWmQdSJ.js                  [0m[1;2m    0.41 kB[0m[2m │ gzip:   0.24 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DS4EA3dC.js                  [0m[1;2m    0.41 kB[0m[2m │ gzip:   0.31 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CkSV9Luo.js                  [0m[1;2m    0.41 kB[0m[2m │ gzip:   0.25 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BCRbq8jp.js                  [0m[1;2m    0.42 kB[0m[2m │ gzip:   0.29 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BWVYCPTK.js                  [0m[1;2m    0.47 kB[0m[2m │ gzip:   0.29 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DV7smCjo.js                  [0m[1;2m    0.48 kB[0m[2m │ gzip:   0.29 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CJb8JxGC.js                  [0m[1;2m    0.50 kB[0m[2m │ gzip:   0.30 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C_EjVcnO.js                  [0m[1;2m    0.50 kB[0m[2m │ gzip:   0.31 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C5TQXDMb.js                  [0m[1;2m    0.50 kB[0m[2m │ gzip:   0.32 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/entry/start.CJOmiUY4.js             [0m[1;2m    0.52 kB[0m[2m │ gzip:   0.31 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DGs-X5Vp.js                  [0m[1;2m    0.52 kB[0m[2m │ gzip:   0.29 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BpsPHbGc.js                  [0m[1;2m    0.52 kB[0m[2m │ gzip:   0.33 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/zdpkyKaR.js                  [0m[1;2m    0.52 kB[0m[2m │ gzip:   0.38 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CR1Ogma7.js                  [0m[1;2m    0.53 kB[0m[2m │ gzip:   0.38 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C_5_0OWv.js                  [0m[1;2m    0.53 kB[0m[2m │ gzip:   0.31 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/5nEmk2bu.js                  [0m[1;2m    0.54 kB[0m[2m │ gzip:   0.30 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BQvSqJrQ.js                  [0m[1;2m    0.56 kB[0m[2m │ gzip:   0.28 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/1CIrbR2Q.js                  [0m[1;2m    0.59 kB[0m[2m │ gzip:   0.38 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DSQwiuj1.js                  [0m[1;2m    0.60 kB[0m[2m │ gzip:   0.39 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BXvXbiZh.js                  [0m[1;2m    0.60 kB[0m[2m │ gzip:   0.37 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DOTrSD3H.js                  [0m[1;2m    0.62 kB[0m[2m │ gzip:   0.38 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CSrFSEx0.js                  [0m[1;2m    0.63 kB[0m[2m │ gzip:   0.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D463B8d-.js                  [0m[1;2m    0.63 kB[0m[2m │ gzip:   0.36 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C3EegiWg.js                  [0m[1;2m    0.64 kB[0m[2m │ gzip:   0.39 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CpiLaDrO.js                  [0m[1;2m    0.65 kB[0m[2m │ gzip:   0.37 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DO8eeo3I.js                  [0m[1;2m    0.65 kB[0m[2m │ gzip:   0.43 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CBFuTPWj.js                  [0m[1;2m    0.65 kB[0m[2m │ gzip:   0.35 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DGOW1qT8.js                  [0m[1;2m    0.67 kB[0m[2m │ gzip:   0.44 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CaM3tfvi.js                  [0m[1;2m    0.68 kB[0m[2m │ gzip:   0.36 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dh71fdD_.js                  [0m[1;2m    0.69 kB[0m[2m │ gzip:   0.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BHHhacaR.js                  [0m[1;2m    0.70 kB[0m[2m │ gzip:   0.46 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dv0yWYFF.js                  [0m[1;2m    0.74 kB[0m[2m │ gzip:   0.36 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DvbP7u24.js                  [0m[1;2m    0.75 kB[0m[2m │ gzip:   0.50 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/LZCIum1w.js                  [0m[1;2m    0.76 kB[0m[2m │ gzip:   0.46 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DdjbPXam.js                  [0m[1;2m    0.80 kB[0m[2m │ gzip:   0.42 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/2.C1hgTzee.js                 [0m[1;2m    0.82 kB[0m[2m │ gzip:   0.52 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CSRnPoYO.js                  [0m[1;2m    0.83 kB[0m[2m │ gzip:   0.50 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BW462adD.js                  [0m[1;2m    0.87 kB[0m[2m │ gzip:   0.52 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/wv2tBZQi.js                  [0m[1;2m    0.88 kB[0m[2m │ gzip:   0.55 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BWaJ3C7D.js                  [0m[1;2m    0.91 kB[0m[2m │ gzip:   0.51 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CpMp0mBm.js                  [0m[1;2m    0.92 kB[0m[2m │ gzip:   0.54 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B1CroMsf.js                  [0m[1;2m    0.92 kB[0m[2m │ gzip:   0.53 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/3SQ5KT5a.js                  [0m[1;2m    0.92 kB[0m[2m │ gzip:   0.51 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dh9PJFmJ.js                  [0m[1;2m    0.94 kB[0m[2m │ gzip:   0.50 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BX-o3EIz.js                  [0m[1;2m    1.04 kB[0m[2m │ gzip:   0.58 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/lM-YLvZH.js                  [0m[1;2m    1.05 kB[0m[2m │ gzip:   0.48 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/7.D41Rg3G4.js                 [0m[1;2m    1.09 kB[0m[2m │ gzip:   0.63 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DTzUSEH8.js                  [0m[1;2m    1.09 kB[0m[2m │ gzip:   0.64 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C9Z__FYS.js                  [0m[1;2m    1.10 kB[0m[2m │ gzip:   0.60 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Bqj0DVIt.js                  [0m[1;2m    1.11 kB[0m[2m │ gzip:   0.65 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B3koHNzP.js                  [0m[1;2m    1.12 kB[0m[2m │ gzip:   0.72 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Da8STgqx.js                  [0m[1;2m    1.13 kB[0m[2m │ gzip:   0.70 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/dTiwAriW.js                  [0m[1;2m    1.13 kB[0m[2m │ gzip:   0.68 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BOkolQqs.js                  [0m[1;2m    1.14 kB[0m[2m │ gzip:   0.55 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B4bepPhE.js                  [0m[1;2m    1.17 kB[0m[2m │ gzip:   0.72 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/26Y1-4rB.js                  [0m[1;2m    1.19 kB[0m[2m │ gzip:   0.74 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B-P1Uyq8.js                  [0m[1;2m    1.21 kB[0m[2m │ gzip:   0.71 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Hak9sRVf.js                  [0m[1;2m    1.25 kB[0m[2m │ gzip:   0.76 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/JVA7wRWo.js                  [0m[1;2m    1.26 kB[0m[2m │ gzip:   0.72 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/hKzGh-52.js                  [0m[1;2m    1.27 kB[0m[2m │ gzip:   0.70 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DVi5cKOT.js                  [0m[1;2m    1.28 kB[0m[2m │ gzip:   0.69 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/PigSugnL.js                  [0m[1;2m    1.30 kB[0m[2m │ gzip:   0.70 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BCEr2jAI.js                  [0m[1;2m    1.32 kB[0m[2m │ gzip:   0.77 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CJ1TLoQF.js                  [0m[1;2m    1.33 kB[0m[2m │ gzip:   0.78 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/6.DF98zi6s.js                 [0m[1;2m    1.34 kB[0m[2m │ gzip:   0.79 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/1l-8ymtB.js                  [0m[1;2m    1.34 kB[0m[2m │ gzip:   0.71 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CR9tZ93c.js                  [0m[1;2m    1.35 kB[0m[2m │ gzip:   0.68 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Bjy-W4x2.js                  [0m[1;2m    1.36 kB[0m[2m │ gzip:   0.65 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D-4KA1m9.js                  [0m[1;2m    1.36 kB[0m[2m │ gzip:   0.66 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B-PCS5zA.js                  [0m[1;2m    1.40 kB[0m[2m │ gzip:   0.70 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BGBfXPIx.js                  [0m[1;2m    1.44 kB[0m[2m │ gzip:   0.78 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/p7Fa3A78.js                  [0m[1;2m    1.44 kB[0m[2m │ gzip:   0.84 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BkW-mzl-.js                  [0m[1;2m    1.46 kB[0m[2m │ gzip:   0.83 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DMzbk8qN.js                  [0m[1;2m    1.47 kB[0m[2m │ gzip:   0.86 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/3.CQi7n3Ye.js                 [0m[1;2m    1.48 kB[0m[2m │ gzip:   0.77 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B1pH5dXO.js                  [0m[1;2m    1.49 kB[0m[2m │ gzip:   0.71 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/oUUdvLrs.js                  [0m[1;2m    1.49 kB[0m[2m │ gzip:   0.93 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DeCngaqu.js                  [0m[1;2m    1.51 kB[0m[2m │ gzip:   0.85 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BahAjTwm.js                  [0m[1;2m    1.55 kB[0m[2m │ gzip:   0.89 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CJH3ep_3.js                  [0m[1;2m    1.55 kB[0m[2m │ gzip:   0.83 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CRcZGluc.js                  [0m[1;2m    1.56 kB[0m[2m │ gzip:   0.76 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/hBR4I1od.js                  [0m[1;2m    1.56 kB[0m[2m │ gzip:   0.85 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/KNgW1fZo.js                  [0m[1;2m    1.57 kB[0m[2m │ gzip:   0.76 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DclECHGd.js                  [0m[1;2m    1.63 kB[0m[2m │ gzip:   0.83 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BGRQnnF2.js                  [0m[1;2m    1.66 kB[0m[2m │ gzip:   0.84 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CiO3JXx7.js                  [0m[1;2m    1.66 kB[0m[2m │ gzip:   0.93 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CaU6e6N4.js                  [0m[1;2m    1.68 kB[0m[2m │ gzip:   0.94 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/xylFSQAW.js                  [0m[1;2m    1.68 kB[0m[2m │ gzip:   0.94 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CpIe18ku.js                  [0m[1;2m    1.72 kB[0m[2m │ gzip:   0.55 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dxj7e8BX.js                  [0m[1;2m    1.74 kB[0m[2m │ gzip:   0.88 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DjOhhVLG.js                  [0m[1;2m    1.83 kB[0m[2m │ gzip:   0.82 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/upDuL0ca.js                  [0m[1;2m    1.85 kB[0m[2m │ gzip:   1.04 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/aZNm1DXx.js                  [0m[1;2m    1.87 kB[0m[2m │ gzip:   1.04 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DasnpDVC.js                  [0m[1;2m    1.89 kB[0m[2m │ gzip:   0.77 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/1.USiPBQuB.js                 [0m[1;2m    1.91 kB[0m[2m │ gzip:   1.06 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CHTJ6C4a.js                  [0m[1;2m    1.94 kB[0m[2m │ gzip:   1.10 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BsbfJrTt.js                  [0m[1;2m    1.95 kB[0m[2m │ gzip:   0.89 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/4.SIOuWW1b.js                 [0m[1;2m    1.97 kB[0m[2m │ gzip:   0.98 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DRbqW1u4.js                  [0m[1;2m    2.02 kB[0m[2m │ gzip:   0.96 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/entry/app.BV1PjYru.js               [0m[1;2m    2.04 kB[0m[2m │ gzip:   0.80 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C9lP4FWY.js                  [0m[1;2m    2.04 kB[0m[2m │ gzip:   0.87 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CDc1Vb3D.js                  [0m[1;2m    2.05 kB[0m[2m │ gzip:   1.01 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C8bVcNXx.js                  [0m[1;2m    2.07 kB[0m[2m │ gzip:   0.87 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BzWcX1gm.js                  [0m[1;2m    2.07 kB[0m[2m │ gzip:   1.06 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/qGz9CBa_.js                  [0m[1;2m    2.10 kB[0m[2m │ gzip:   0.88 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CPLFVNxS.js                  [0m[1;2m    2.12 kB[0m[2m │ gzip:   0.95 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DJqXWVRL.js                  [0m[1;2m    2.14 kB[0m[2m │ gzip:   0.90 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CP1rWjpH.js                  [0m[1;2m    2.16 kB[0m[2m │ gzip:   1.12 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/B1F_0bnw.js                  [0m[1;2m    2.21 kB[0m[2m │ gzip:   1.06 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DkTKhn5C.js                  [0m[1;2m    2.23 kB[0m[2m │ gzip:   1.16 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Ch7cey55.js                  [0m[1;2m    2.24 kB[0m[2m │ gzip:   1.00 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BGfA2oQG.js                  [0m[1;2m    2.32 kB[0m[2m │ gzip:   1.04 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Qa3iLJWP.js                  [0m[1;2m    2.37 kB[0m[2m │ gzip:   0.89 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CElFSg8P.js                  [0m[1;2m    2.42 kB[0m[2m │ gzip:   1.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CXnZM-Nf.js                  [0m[1;2m    2.42 kB[0m[2m │ gzip:   1.13 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/YlzcZYWN.js                  [0m[1;2m    2.43 kB[0m[2m │ gzip:   1.03 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BcBB30ub.js                  [0m[1;2m    2.46 kB[0m[2m │ gzip:   1.33 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BjYI8dhz.js                  [0m[1;2m    2.47 kB[0m[2m │ gzip:   1.13 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Bjg1FiVd.js                  [0m[1;2m    2.47 kB[0m[2m │ gzip:   1.01 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/iLCLl-5n.js                  [0m[1;2m    2.47 kB[0m[2m │ gzip:   1.30 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BaXwJpWq.js                  [0m[1;2m    2.52 kB[0m[2m │ gzip:   1.19 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DLXDdhyK.js                  [0m[1;2m    2.60 kB[0m[2m │ gzip:   1.43 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BiMsFFN_.js                  [0m[1;2m    2.61 kB[0m[2m │ gzip:   1.35 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BECLvyNb.js                  [0m[1;2m    2.66 kB[0m[2m │ gzip:   1.42 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CjhsRFLe.js                  [0m[1;2m    2.66 kB[0m[2m │ gzip:   1.28 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/cD8rF-Vw.js                  [0m[1;2m    2.71 kB[0m[2m │ gzip:   1.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/p0dfWXuO.js                  [0m[1;2m    2.80 kB[0m[2m │ gzip:   1.34 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BqpFWvKu.js                  [0m[1;2m    2.80 kB[0m[2m │ gzip:   1.55 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DNWPCnjT.js                  [0m[1;2m    2.90 kB[0m[2m │ gzip:   1.40 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CEFdYGQ4.js                  [0m[1;2m    2.90 kB[0m[2m │ gzip:   1.34 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/jK6vAkqq.js                  [0m[1;2m    2.92 kB[0m[2m │ gzip:   1.52 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BLbzjUaV.js                  [0m[1;2m    2.96 kB[0m[2m │ gzip:   1.39 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/3ymKbqSp.js                  [0m[1;2m    2.97 kB[0m[2m │ gzip:   1.36 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CR3yefiA.js                  [0m[1;2m    3.14 kB[0m[2m │ gzip:   1.52 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/ClNaFHRt.js                  [0m[1;2m    3.15 kB[0m[2m │ gzip:   1.50 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DwhXSSGr.js                  [0m[1;2m    3.25 kB[0m[2m │ gzip:   1.46 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BXgVOBG5.js                  [0m[1;2m    3.27 kB[0m[2m │ gzip:   1.47 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D_ESCULk.js                  [0m[1;2m    3.31 kB[0m[2m │ gzip:   1.40 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D3oKByup.js                  [0m[1;2m    3.33 kB[0m[2m │ gzip:   2.02 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DJFrA4nv.js                  [0m[1;2m    3.34 kB[0m[2m │ gzip:   1.58 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/ifxXhTOO.js                  [0m[1;2m    3.40 kB[0m[2m │ gzip:   1.50 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/rqf_V7Lc.js                  [0m[1;2m    3.47 kB[0m[2m │ gzip:   1.71 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C_UcIgej.js                  [0m[1;2m    3.47 kB[0m[2m │ gzip:   1.73 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/tnVFwE0j.js                  [0m[1;2m    3.60 kB[0m[2m │ gzip:   1.37 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BD9AMQkN.js                  [0m[1;2m    3.72 kB[0m[2m │ gzip:   1.84 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D6zc0cUO.js                  [0m[1;2m    3.79 kB[0m[2m │ gzip:   1.72 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/ZpNubZZ_.js                  [0m[1;2m    3.81 kB[0m[2m │ gzip:   1.59 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/73P-F8U9.js                  [0m[1;2m    3.81 kB[0m[2m │ gzip:   1.90 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/GZmu99Fo.js                  [0m[1;2m    3.84 kB[0m[2m │ gzip:   1.58 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DEdPwm2c.js                  [0m[1;2m    3.86 kB[0m[2m │ gzip:   1.88 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CVYb4e6m.js                  [0m[1;2m    3.92 kB[0m[2m │ gzip:   1.85 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DEWZKVv3.js                  [0m[1;2m    4.07 kB[0m[2m │ gzip:   1.94 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CR7dvLJ4.js                  [0m[1;2m    4.13 kB[0m[2m │ gzip:   2.11 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CvqMZYuf.js                  [0m[1;2m    4.19 kB[0m[2m │ gzip:   1.91 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/bShcHfOZ.js                  [0m[1;2m    4.24 kB[0m[2m │ gzip:   1.99 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BUe16zE4.js                  [0m[1;2m    4.35 kB[0m[2m │ gzip:   2.16 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BI2r-hyN.js                  [0m[1;2m    4.57 kB[0m[2m │ gzip:   2.18 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Wu2ux-Fn.js                  [0m[1;2m    4.70 kB[0m[2m │ gzip:   2.22 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/tuAJdZsI.js                  [0m[1;2m    4.76 kB[0m[2m │ gzip:   2.28 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Ke-GOEW9.js                  [0m[1;2m    5.08 kB[0m[2m │ gzip:   2.27 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dr9rmg8t.js                  [0m[1;2m    5.28 kB[0m[2m │ gzip:   2.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D4SHFYCI.js                  [0m[1;2m    5.32 kB[0m[2m │ gzip:   2.24 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/V0F2hNk9.js                  [0m[1;2m    5.46 kB[0m[2m │ gzip:   2.48 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/aGu1RaYf.js                  [0m[1;2m    5.54 kB[0m[2m │ gzip:   2.26 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DWRKyvJ-.js                  [0m[1;2m    5.56 kB[0m[2m │ gzip:   2.40 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/531-IPPG.js                  [0m[1;2m    5.57 kB[0m[2m │ gzip:   2.69 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/5k5YNuRS.js                  [0m[1;2m    5.97 kB[0m[2m │ gzip:   2.51 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/F90s6HK_.js                  [0m[1;2m    6.30 kB[0m[2m │ gzip:   2.60 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DwUuKi_Q.js                  [0m[1;2m    6.55 kB[0m[2m │ gzip:   2.58 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BMhS-uq9.js                  [0m[1;2m    7.55 kB[0m[2m │ gzip:   3.07 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DoVWcw3Q.js                  [0m[1;2m    7.96 kB[0m[2m │ gzip:   3.49 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C_mGJ3Jy.js                  [0m[1;2m    8.18 kB[0m[2m │ gzip:   3.37 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Boj4HSji.js                  [0m[1;2m    8.29 kB[0m[2m │ gzip:   2.54 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Dhhcn_CA.js                  [0m[1;2m    8.58 kB[0m[2m │ gzip:   4.10 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DC-R59BF.js                  [0m[1;2m    9.39 kB[0m[2m │ gzip:   4.45 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D5l_8KUR.js                  [0m[1;2m   11.78 kB[0m[2m │ gzip:   4.22 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DGokiC3s.js                  [0m[1;2m   11.85 kB[0m[2m │ gzip:   6.05 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Cb2OgvrR.js                  [0m[1;2m   12.11 kB[0m[2m │ gzip:   4.30 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Cgnqi5KA.js                  [0m[1;2m   12.82 kB[0m[2m │ gzip:   4.60 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BNjRHcgO.js                  [0m[1;2m   12.88 kB[0m[2m │ gzip:   4.64 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/Cu9sx8W2.js                  [0m[1;2m   12.92 kB[0m[2m │ gzip:   5.30 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DZJEcL8n.js                  [0m[1;2m   16.50 kB[0m[2m │ gzip:   6.54 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BakFZ2ml.js                  [0m[1;2m   16.69 kB[0m[2m │ gzip:   6.64 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/p0pDTEuW.js                  [0m[1;2m   19.00 kB[0m[2m │ gzip:   6.84 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/BJ2OcN8V.js                  [0m[1;2m   19.58 kB[0m[2m │ gzip:   7.09 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CcGrHbps.js                  [0m[1;2m   20.31 kB[0m[2m │ gzip:   8.00 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DqHi-6vF.js                  [0m[1;2m   28.67 kB[0m[2m │ gzip:  10.76 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/5.C79r04ys.js                 [0m[1;2m   35.32 kB[0m[2m │ gzip:  11.53 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CA93Z2eM.js                  [0m[1;2m   37.94 kB[0m[2m │ gzip:  12.34 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/nodes/0.DQqfs1Kd.js                 [0m[1;2m   42.77 kB[0m[2m │ gzip:  15.12 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/73lFXAp6.js                  [0m[1;2m   55.04 kB[0m[2m │ gzip:  10.41 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/5I1j5qRd.js                  [0m[1;2m   55.73 kB[0m[2m │ gzip:  14.11 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/D8SR3GGH.js                  [0m[1;2m   71.68 kB[0m[2m │ gzip:  16.85 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CvpFlG-b.js                  [0m[1;2m  103.05 kB[0m[2m │ gzip:  38.16 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/FGVCSpsQ.js                  [0m[1;2m  109.85 kB[0m[2m │ gzip:  35.06 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/DiUFvEzU.js                  [0m[1;2m  267.98 kB[0m[2m │ gzip:  81.04 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/CXP1cmYR.js                  [0m[1;2m  350.67 kB[0m[2m │ gzip: 103.93 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/tFw2_zZo.js                  [0m[1;2m  700.81 kB[0m[2m │ gzip: 258.84 kB[0m
[2m.svelte-kit/output/client/[0m[36m_app/immutable/chunks/C7XsQQIh.js                  [0m[1;2m2,639.15 kB[0m[2m │ gzip: 774.86 kB[0m

[2K[1G[2K[1G[33m[33m[INEFFECTIVE_DYNAMIC_IMPORT] [0msrc/lib/services/database.service.ts is dynamically imported by src/lib/services/migration.service.ts but also statically imported by src/lib/components/app/chat/ChatMessages/ChatMessage/ChatMessage.svelte, src/lib/services/conversation-search.service.ts, src/lib/services/index.ts, src/lib/services/search-chats.service.ts, src/lib/stores/chat/flows.svelte.ts, ..., dynamic import will not move module into another chunk.
[39m
[32m✓ built in 18.72s[39m
Building service worker
[36mvite v8.3.6 [32mbuilding serviceWorker environment for production...[36m[39m
[2K
[32m✓[0m 24 modules transformed.
[2K
rendering chunks (1)...[2K
computing gzip size...
[2K
[2m.svelte-kit/output/client/[0m[32m.vite/service-worker-manifest.json  [0m[1;2m 0.16 kB[0m[2m │ gzip: 0.11 kB[0m
[2m.svelte-kit/output/client/[0m[36mservice-worker.js                   [0m[1;2m13.65 kB[0m[2m │ gzip: 3.05 kB[0m

[32m✓ built in 63ms[39m

Run [1m[36mnpm run preview[39m[22m to preview your production build locally.
[1m[36m
> Using @sveltejs/adapter-static[39m[22m
[1m[33madapter_fallback_overwrites
Overwriting `dist/index.html` with fallback page. Consider using a different name for the fallback.
https://svelte.dev/e/kit/adapter_fallback_overwrites[39m[22m
Wrote site to "./dist"
[32m✔ done[39m
Generated 48 apple-splash link tags
Updated index.html
Created build.json (version: 12977)
Relativized base refs in index.html
~/source
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/share/doc/llama-cpp -DCMAKE_INSTALL_INFODIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/qk6pmqmgkm4xqd7sccmprkcmnqgqv6w9-llama-cpp-1.1.1-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/lib -DCMAKE_STRIP=/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1 -DGGML_NATIVE:BOOL=FALSE -DLLAMA_BUILD_EXAMPLES:BOOL=FALSE -DLLAMA_BUILD_SERVER:BOOL=TRUE -DLLAMA_BUILD_TESTS:BOOL=TRUE -DLLAMA_TESTS_INSTALL:BOOL=FALSE -DLLAMA_BUILD_IS_DEV:BOOL=FALSE -DLLAMA_OPENSSL:BOOL=TRUE -DBUILD_SHARED_LIBS:BOOL=TRUE -DGGML_BLAS:BOOL=TRUE -DGGML_CLBLAST:BOOL=FALSE -DGGML_CUDA:BOOL=FALSE -DGGML_HIP:BOOL=FALSE -DGGML_METAL:BOOL=FALSE -DGGML_RPC:BOOL=FALSE -DGGML_SYCL:BOOL=FALSE -DGGML_VULKAN:BOOL=FALSE -DLLAMA_BUILD_NUMBER:STRING=12977 -DLLAMA_BUILD_COMMIT:STRING=1579b02 -DGGML_CPU_ALL_VARIANTS:BOOL=TRUE -DGGML_BACKEND_DL:BOOL=TRUE -DGGML_BACKEND_DIR:STRING=/nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1/bin
-- The C compiler identification is GNU 16.2.0
-- The CXX compiler identification is GNU 16.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- llama.cpp version: 1.1.1
[0mCMAKE_BUILD_TYPE=Release[0m
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
[33mCMake Warning at cmake/build-info.cmake:14 (message):
  Git not found.  Build info will not be accurate.
Call Stack (most recent call first):
  CMakeLists.txt:151 (include)

[0m
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/gcc
-- Setting GGML_NATIVE_DEFAULT to OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- GGML_SYSTEM_ARCH: x86
-- Found OpenMP_C: -fopenmp (found version "5.2")
-- Found OpenMP_CXX: -fopenmp (found version "5.2")
-- Found OpenMP: TRUE (found version "5.2")
-- Including CPU backend
-- x86 detected
-- Adding CPU backend variant ggml-cpu-x64:  
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sse42: -msse4.2 GGML_SSE42
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sandybridge: -msse4.2;-mavx GGML_SSE42;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-ivybridge: -msse4.2;-mf16c;-mavx GGML_SSE42;GGML_F16C;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-piledriver: -msse4.2;-mf16c;-mfma;-mavx GGML_SSE42;GGML_F16C;GGML_FMA;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-haswell: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2
-- x86 detected
-- Adding CPU backend variant ggml-cpu-skylakex: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cannonlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cascadelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-icelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cooperlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-zen4: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-alderlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavxvnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sapphirerapids: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16;-mamx-tile;-mamx-int8 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16;GGML_AMX_TILE;GGML_AMX_INT8
-- Looking for sgemm_
-- Looking for sgemm_ - found
-- Found BLAS: /nix/store/ng27llpbryivpkczdy0yf5kx76kiq9b7-blas-3/lib/libblas.so
-- BLAS found, Libraries: /nix/store/ng27llpbryivpkczdy0yf5kx76kiq9b7-blas-3/lib/libblas.so
-- Found PkgConfig: /nix/store/pwb58krz8i9lh9dhgi3nzp046abawapl-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'blas'
--   Found blas, version 3
-- BLAS found, Includes: /nix/store/gxbpypavihwrjsc2m95vfiqn9x1m9jjw-blas-3-dev/include
-- Including BLAS backend
-- ggml version: 1.2.0
-- ggml commit:  1579b02
-- Found OpenSSL: /nix/store/riyapa7ii5bv910nr7gcdb5qz37371zw-openssl-3.5.9/lib/libcrypto.so (found version "3.5.9")
-- Performing Test OPENSSL_VERSION_SUPPORTED
-- Performing Test OPENSSL_VERSION_SUPPORTED - Success
-- OpenSSL found: 3.5.9
[33mCMake Warning at common/CMakeLists.txt:33 (message):
  Git repository not found; to enable automatic generation of build info,
  make sure Git is installed and the project is a Git repository.

[0m
-- Generating embedded license file for target: llama-app
-- Configuring done (3.0s)
-- Generating done (0.3s)
[33mCMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 51 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8
[1/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o
[2/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml.cpp.o
[3/615] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o
[4/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o
[5/615] Building C object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.c.o
[6/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/hbm.cpp.o
[7/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.cpp.o
[8/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o
[9/615] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o
[10/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/traits.cpp.o
[11/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/amx.cpp.o
[12/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/mmq.cpp.o
[13/615] Building C object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/quants.c.o
[14/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[15/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o
[16/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/tiled/tiled.cpp.o
[17/615] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend-meta.cpp.o
[18/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/vec.cpp.o
[19/615] Building C object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/quants.c.o
[20/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/llamafile/sgemm.cpp.o
[21/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/binary-ops.cpp.o
[22/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[23/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/repack.cpp.o
[24/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/hbm.cpp.o
[25/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.cpp.o
[26/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.c.o
[27/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/unary-ops.cpp.o
[28/615] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o
[29/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/quants.c.o
[30/615] Linking CXX shared library bin/libggml-base.so.1.2.0
[31/615] Creating library symlink bin/libggml-base.so.1 bin/libggml-base.so
[32/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/traits.cpp.o
[33/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/amx.cpp.o
[34/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[35/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/mmq.cpp.o
[36/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/tiled/tiled.cpp.o
[37/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/vec.cpp.o
[38/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/binary-ops.cpp.o
[39/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/llamafile/sgemm.cpp.o
[40/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/quants.c.o
[41/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/repack.cpp.o
[42/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[43/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/repack.cpp.o
[44/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/hbm.cpp.o
[45/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/unary-ops.cpp.o
[46/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.c.o
[47/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.cpp.o
[48/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/traits.cpp.o
[49/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/quants.c.o
[50/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/mmq.cpp.o
[51/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/amx.cpp.o
[52/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[53/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/repack.cpp.o
[54/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/vec.cpp.o
[55/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/binary-ops.cpp.o
[56/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ops.cpp.o
[57/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/unary-ops.cpp.o
[58/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[59/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/quants.c.o
[60/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/repack.cpp.o
[61/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ggml-cpu.cpp.o
[62/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/hbm.cpp.o
[63/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/tiled/tiled.cpp.o
[64/615] Building C object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ggml-cpu.c.o
[65/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/llamafile/sgemm.cpp.o
[66/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/traits.cpp.o
[67/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/repack.cpp.o
[68/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/amx/amx.cpp.o
[69/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/amx/mmq.cpp.o
[70/615] Building C object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/quants.c.o
[71/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[72/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ops.cpp.o
[73/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/vec.cpp.o
[74/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/binary-ops.cpp.o
[75/615] Building C object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/arch/x86/quants.c.o
[76/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[77/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/unary-ops.cpp.o
[78/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/arch/x86/repack.cpp.o
[79/615] Building C object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ggml-cpu.c.o
[80/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/hbm.cpp.o
[81/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ggml-cpu.cpp.o
[82/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/tiled/tiled.cpp.o
[83/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/llamafile/sgemm.cpp.o
[84/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/traits.cpp.o
[85/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/repack.cpp.o
[86/615] Building C object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/quants.c.o
[87/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/amx/amx.cpp.o
[88/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/amx/mmq.cpp.o
[89/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[90/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/vec.cpp.o
[91/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ops.cpp.o
[92/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/binary-ops.cpp.o
[93/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/arch/x86/repack.cpp.o
[94/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/unary-ops.cpp.o
[95/615] Building C object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/arch/x86/quants.c.o
[96/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[97/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.cpp.o
[98/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/hbm.cpp.o
[99/615] Building C object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.c.o
[100/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/tiled/tiled.cpp.o
[101/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/llamafile/sgemm.cpp.o
[102/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/traits.cpp.o
[103/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/repack.cpp.o
[104/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/amx.cpp.o
[105/615] Building C object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/quants.c.o
[106/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/mmq.cpp.o
[107/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-ivybridge.dir/ggml-cpu/ops.cpp.o
[108/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[109/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/vec.cpp.o
[110/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/binary-ops.cpp.o
[111/615] Building C object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/arch/x86/quants.c.o
[112/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[113/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/unary-ops.cpp.o
[114/615] Building C object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.c.o
[115/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.cpp.o
[116/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/hbm.cpp.o
[117/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/tiled/tiled.cpp.o
[118/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/repack.cpp.o
[119/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/arch/x86/repack.cpp.o
[120/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/traits.cpp.o
[121/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/llamafile/sgemm.cpp.o
[122/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/amx.cpp.o
[123/615] Building C object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/quants.c.o
[124/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/mmq.cpp.o
[125/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[126/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-piledriver.dir/ggml-cpu/ops.cpp.o
[127/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/vec.cpp.o
[128/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/binary-ops.cpp.o
[129/615] Building C object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/arch/x86/quants.c.o
[130/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[131/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/unary-ops.cpp.o
[132/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ggml-cpu.cpp.o
[133/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ggml-cpu.c.o
[134/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/hbm.cpp.o
[135/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/tiled/tiled.cpp.o
[136/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/quants.c.o
[137/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/traits.cpp.o
[138/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/repack.cpp.o
[139/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/amx/amx.cpp.o
[140/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/amx/mmq.cpp.o
[141/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ops.cpp.o
[142/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/llamafile/sgemm.cpp.o
[143/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[144/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/arch/x86/repack.cpp.o
[145/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/vec.cpp.o
[146/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/binary-ops.cpp.o
[147/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/arch/x86/quants.c.o
[148/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[149/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/unary-ops.cpp.o
[150/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ggml-cpu.c.o
[151/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/tiled/tiled.cpp.o
[152/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/hbm.cpp.o
[153/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ggml-cpu.cpp.o
[154/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/repack.cpp.o
[155/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/traits.cpp.o
[156/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/quants.c.o
[157/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/amx/amx.cpp.o
[158/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/amx/mmq.cpp.o
[159/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/arch/x86/repack.cpp.o
[160/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/llamafile/sgemm.cpp.o
[161/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ops.cpp.o
[162/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[163/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/vec.cpp.o
[164/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/binary-ops.cpp.o
[165/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/arch/x86/quants.c.o
[166/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[167/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/unary-ops.cpp.o
[168/615] Building C object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.c.o
[169/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/tiled/tiled.cpp.o
[170/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/hbm.cpp.o
[171/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.cpp.o
[172/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/repack.cpp.o
[173/615] Building C object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/quants.c.o
[174/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/traits.cpp.o
[175/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/amx.cpp.o
[176/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/mmq.cpp.o
[177/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/arch/x86/repack.cpp.o
[178/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cannonlake.dir/ggml-cpu/ops.cpp.o
[179/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/llamafile/sgemm.cpp.o
[180/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[181/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/vec.cpp.o
[182/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/binary-ops.cpp.o
[183/615] Building C object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/arch/x86/quants.c.o
[184/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[185/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/unary-ops.cpp.o
[186/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ggml-cpu.cpp.o
[187/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ggml-cpu.c.o
[188/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/hbm.cpp.o
[189/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/tiled/tiled.cpp.o
[190/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/repack.cpp.o
[191/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/traits.cpp.o
[192/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/quants.c.o
[193/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/amx/amx.cpp.o
[194/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/amx/mmq.cpp.o
[195/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/arch/x86/repack.cpp.o
[196/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cascadelake.dir/ggml-cpu/ops.cpp.o
[197/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/llamafile/sgemm.cpp.o
[198/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[199/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/vec.cpp.o
[200/615] Building C object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/arch/x86/quants.c.o
[201/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/binary-ops.cpp.o
[202/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[203/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/unary-ops.cpp.o
[204/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/ggml-cpu.cpp.o
[205/615] Building C object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/ggml-cpu.c.o
[206/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/hbm.cpp.o
[207/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/tiled/tiled.cpp.o
[208/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/traits.cpp.o
[209/615] Building C object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/quants.c.o
[210/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/repack.cpp.o
[211/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/amx/amx.cpp.o
[212/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/amx/mmq.cpp.o
[213/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/arch/x86/repack.cpp.o
[214/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/llamafile/sgemm.cpp.o
[215/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ops.cpp.o
[216/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[217/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/vec.cpp.o
[218/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/binary-ops.cpp.o
[219/615] Building C object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/arch/x86/quants.c.o
[220/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[221/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/unary-ops.cpp.o
[222/615] Building C object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.c.o
[223/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/tiled/tiled.cpp.o
[224/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/hbm.cpp.o
[225/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.cpp.o
[226/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/repack.cpp.o
[227/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/traits.cpp.o
[228/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/amx.cpp.o
[229/615] Building C object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/quants.c.o
[230/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/mmq.cpp.o
[231/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/llamafile/sgemm.cpp.o
[232/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/arch/x86/repack.cpp.o
[233/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-cooperlake.dir/ggml-cpu/ops.cpp.o
[234/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[235/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/vec.cpp.o
[236/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/binary-ops.cpp.o
[237/615] Building C object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/arch/x86/quants.c.o
[238/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[239/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/unary-ops.cpp.o
[240/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu.cpp.o
[241/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ggml-cpu.c.o
[242/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/hbm.cpp.o
[243/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/arch/x86/repack.cpp.o
[244/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/tiled/tiled.cpp.o
[245/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/llamafile/sgemm.cpp.o
[246/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/repack.cpp.o
[247/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/traits.cpp.o
[248/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/amx.cpp.o
[249/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/quants.c.o
[250/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-zen4.dir/ggml-cpu/ops.cpp.o
[251/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/tiled/tiled-kernel.cpp.o
[252/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/vec.cpp.o
[253/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/binary-ops.cpp.o
[254/615] Building C object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/arch/x86/quants.c.o
[255/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/unary-ops.cpp.o
[256/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o
[257/615] Building CXX object ggml/src/ggml-blas/CMakeFiles/ggml-blas.dir/ggml-blas.cpp.o
[258/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/tiled/tiled.cpp.o
[259/615] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-backend-dl.cpp.o
[260/615] Linking CXX shared module bin/libggml-cpu-x64.so
[261/615] Linking CXX shared module bin/libggml-cpu-sse42.so
[262/615] Linking CXX shared module bin/libggml-cpu-sandybridge.so
[263/615] Linking CXX shared module bin/libggml-cpu-ivybridge.so
[264/615] Linking CXX shared module bin/libggml-cpu-piledriver.so
[265/615] Linking CXX shared module bin/libggml-cpu-haswell.so
[266/615] Linking CXX shared module bin/libggml-cpu-skylakex.so
[267/615] Linking CXX shared module bin/libggml-cpu-cannonlake.so
[268/615] Linking CXX shared module bin/libggml-cpu-cascadelake.so
[269/615] Linking CXX shared module bin/libggml-cpu-icelake.so
[270/615] Linking CXX shared module bin/libggml-cpu-cooperlake.so
[271/615] Linking CXX shared module bin/libggml-cpu-zen4.so
[272/615] Linking CXX shared module bin/libggml-blas.so
[273/615] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-backend-reg.cpp.o
[274/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ops.cpp.o
[275/615] Linking CXX shared module bin/libggml-cpu-alderlake.so
[276/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/repack.cpp.o
[277/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o
[278/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/arch/x86/repack.cpp.o
[279/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/llamafile/sgemm.cpp.o
[280/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_8_cxx.cxx.o
[281/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_9_cxx.cxx.o
[282/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_11_cxx.cxx.o
[283/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_10_cxx.cxx.o
[284/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_7_cxx.cxx.o
[285/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_6_cxx.cxx.o
[286/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_5_cxx.cxx.o
[287/615] Building CXX object src/CMakeFiles/llama.dir/llama.cpp.o
[288/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_0_cxx.cxx.o
[289/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_4_cxx.cxx.o
[290/615] Building CXX object src/CMakeFiles/llama.dir/llama-adapter.cpp.o
[291/615] Building CXX object src/CMakeFiles/llama.dir/llama-arch.cpp.o
[292/615] Building CXX object src/CMakeFiles/llama.dir/llama-cparams.cpp.o
[293/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_2_cxx.cxx.o
[294/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_3_cxx.cxx.o
[295/615] Building CXX object src/CMakeFiles/llama.dir/llama-hparams.cpp.o
[296/615] Building CXX object ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/ops.cpp.o
[297/615] Linking CXX shared module bin/libggml-cpu-sapphirerapids.so
[298/615] Linking CXX shared library bin/libggml.so.1.2.0
[299/615] Creating library symlink bin/libggml.so.1 bin/libggml.so
[300/615] Building CXX object src/CMakeFiles/llama.dir/llama-io.cpp.o
[301/615] Building CXX object src/CMakeFiles/llama.dir/llama-impl.cpp.o
[302/615] Building CXX object src/CMakeFiles/llama.dir/Unity/unity_1_cxx.cxx.o
[303/615] Building CXX object src/CMakeFiles/llama.dir/llama-chat.cpp.o
[304/615] Building CXX object src/CMakeFiles/llama.dir/llama-batch.cpp.o
[305/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache-dsa.cpp.o
[306/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache-iswa.cpp.o
[307/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache-dsa-iswa.cpp.o
[308/615] Building CXX object src/CMakeFiles/llama.dir/llama-memory.cpp.o
[309/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache-msa.cpp.o
[310/615] Building CXX object src/CMakeFiles/llama.dir/llama-context.cpp.o
[311/615] Building CXX object src/CMakeFiles/llama.dir/llama-graph.cpp.o
[312/615] Building CXX object src/CMakeFiles/llama.dir/llama-memory-hybrid.cpp.o
[313/615] Building CXX object src/CMakeFiles/llama.dir/llama-memory-hybrid-iswa.cpp.o
[314/615] Building CXX object src/CMakeFiles/llama.dir/llama-grammar.cpp.o
[315/615] Building CXX object src/CMakeFiles/llama.dir/llama-moe-cache.cpp.o
[316/615] Building CXX object src/CMakeFiles/llama.dir/llama-mmap.cpp.o
[317/615] Building CXX object src/CMakeFiles/llama.dir/llama-memory-recurrent.cpp.o
[318/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache-dsv4.cpp.o
[319/615] Building CXX object src/CMakeFiles/llama.dir/llama-model-saver.cpp.o
[320/615] Building CXX object src/CMakeFiles/llama.dir/llama-memory-hybrid-idx.cpp.o
[321/615] Building CXX object src/CMakeFiles/llama.dir/unicode-data.cpp.o
[322/615] Building CXX object vendor/hash/CMakeFiles/vendor-hash.dir/hash.cpp.o
[323/615] Building CXX object src/CMakeFiles/llama.dir/llama-kv-cache.cpp.o
[324/615] Building CXX object vendor/hash/CMakeFiles/vendor-hash.dir/sha1/sha1.c.o
[325/615] Building C object vendor/hash/CMakeFiles/vendor-hash.dir/sha256/sha256.c.o
[326/615] Building C object vendor/hash/CMakeFiles/vendor-hash.dir/xxhash/xxhash.c.o
[327/615] Building CXX object common/CMakeFiles/llama-common-base.dir/build-info.cpp.o
[328/615] Linking CXX static library vendor/hash/libvendor-hash.a
[329/615] Linking CXX static library common/libllama-common-base.a
[330/615] Building CXX object src/CMakeFiles/llama.dir/llama-sampler.cpp.o
[331/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/parsers.cpp.o
[332/615] Building CXX object src/CMakeFiles/llama.dir/llama-vocab.cpp.o
[333/615] Building CXX object src/CMakeFiles/llama.dir/llama-model-loader.cpp.o
[334/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/apertus.cpp.o
[335/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/cohere2moe.cpp.o
[336/615] Building CXX object src/CMakeFiles/llama.dir/unicode.cpp.o
[337/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/functionary-v3-2.cpp.o
[338/615] Building CXX object src/CMakeFiles/llama.dir/llama-model.cpp.o
[339/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/deepseek.cpp.o
[340/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/gemma4.cpp.o
[341/615] Building CXX object src/CMakeFiles/llama.dir/llama-quant.cpp.o
[342/615] Linking CXX shared library bin/libllama.so.1.1.1
[343/615] Creating library symlink bin/libllama.so.1 bin/libllama.so
[344/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/gigachat-v3.cpp.o
[345/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/gpt-oss.cpp.o
[346/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/harmony-xml.cpp.o
[347/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/inkling.cpp.o
[348/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/k2-horizon.cpp.o
[349/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/kimi-k2.cpp.o
[350/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/kimi-k3.cpp.o
[351/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/ling3.cpp.o
[352/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/lfm2.cpp.o
[353/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/llm-jp-harmony.cpp.o
[354/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/minicpm5.cpp.o
[355/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/minimax-m3.cpp.o
[356/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/ministral3.cpp.o
[357/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/muse-glimmer.cpp.o
[358/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/muse-spark.cpp.o
[359/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/olala.cpp.o
[360/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/translate-gemma.cpp.o
[361/615] Building CXX object common/CMakeFiles/llama-common.dir/parsers/qwen3-coder.cpp.o
[362/615] Building CXX object common/CMakeFiles/llama-common.dir/chat-auto-parser-generator.cpp.o
[363/615] Building CXX object common/CMakeFiles/llama-common.dir/chat-auto-parser-helpers.cpp.o
[364/615] Building CXX object common/CMakeFiles/llama-common.dir/chat-tts-norm.cpp.o
[365/615] Building CXX object common/CMakeFiles/llama-common.dir/console.cpp.o
[366/615] Building CXX object common/CMakeFiles/llama-common.dir/chat-peg-parser.cpp.o
[367/615] Building CXX object common/CMakeFiles/llama-common.dir/chat-diff-analyzer.cpp.o
[368/615] Building CXX object common/CMakeFiles/llama-common.dir/file-lock.cpp.o
[369/615] Building CXX object vendor/cpp-httplib/CMakeFiles/cpp-httplib.dir/httplib.cpp.o
[370/615] Linking CXX static library vendor/cpp-httplib/libcpp-httplib.a
[371/615] Building CXX object common/CMakeFiles/llama-common.dir/debug.cpp.o
[372/615] Building CXX object common/CMakeFiles/llama-common.dir/imatrix-loader.cpp.o
[373/615] Building CXX object common/CMakeFiles/llama-common.dir/common.cpp.o
[374/615] Building CXX object common/CMakeFiles/llama-common.dir/chat.cpp.o
[375/615] Building CXX object common/CMakeFiles/llama-common.dir/fit.cpp.o
[376/615] Building CXX object common/CMakeFiles/llama-common.dir/llguidance.cpp.o
[377/615] Building CXX object common/CMakeFiles/llama-common.dir/hf-cache.cpp.o
[378/615] Building CXX object common/CMakeFiles/llama-common.dir/log.cpp.o
[379/615] Building CXX object common/CMakeFiles/llama-common.dir/ngram-mod.cpp.o
[380/615] Building CXX object common/CMakeFiles/llama-common.dir/ngram-cache.cpp.o
[381/615] Building CXX object common/CMakeFiles/llama-common.dir/json-schema.cpp.o
[382/615] Building CXX object common/CMakeFiles/llama-common.dir/download.cpp.o
[383/615] Building CXX object common/CMakeFiles/llama-common.dir/ngram-map.cpp.o
[384/615] Building CXX object common/CMakeFiles/llama-common.dir/reasoning-budget.cpp.o
[385/615] Building CXX object common/CMakeFiles/llama-common.dir/subproc.cpp.o
[386/615] Building CXX object common/CMakeFiles/llama-common.dir/json-schema-to-grammar.cpp.o
[387/615] Building CXX object common/CMakeFiles/llama-common.dir/trie.cpp.o
[388/615] Building CXX object common/CMakeFiles/llama-common.dir/unicode.cpp.o
[389/615] Building CXX object common/CMakeFiles/llama-common.dir/sampling.cpp.o
[390/615] Building CXX object common/CMakeFiles/llama-common.dir/json.cpp.o
[391/615] Building CXX object common/CMakeFiles/llama-common.dir/arg.cpp.o
[392/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/lexer.cpp.o
[393/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/string.cpp.o
[394/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/parser.cpp.o
[395/615] Building CXX object common/CMakeFiles/llama-common.dir/peg-parser.cpp.o
[396/615] Building CXX object common/CMakeFiles/llama-common.dir/preset.cpp.o
[397/615] Building CXX object common/CMakeFiles/llama-common.dir/speculative.cpp.o
[398/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_4_cxx.cxx.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/models/siglip.cpp:1,
                 from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_4_cxx.cxx:4:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[399/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/caps.cpp.o
[400/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/runtime.cpp.o
[401/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_1_cxx.cxx.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/models/hy-v4.cpp:1,
                 from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_1_cxx.cxx:4:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[402/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_2_cxx.cxx.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/models/qwen2vl.cpp:1,
                 from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_2_cxx.cxx:4:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_2_cxx.cxx:13:
/build/source/tools/mtmd/models/qwen3vl.cpp: In member function 'virtual ggml_cgraph* mtmd_graph_qwen3vl::build()':
/build/source/tools/mtmd/models/qwen3vl.cpp:40:90: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   40 |     ggml_tensor * learned_pos_embd = resize_position_embeddings(GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ALIGN_CORNERS);
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_2_cxx.cxx:28:
/build/source/tools/mtmd/models/ling3vl.cpp: In member function 'virtual ggml_cgraph* mtmd_graph_ling3vl::build()':
/build/source/tools/mtmd/models/ling3vl.cpp:41:90: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   41 |     ggml_tensor * learned_pos_embd = resize_position_embeddings(GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ALIGN_CORNERS);
      |                                                                 ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[403/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_0_cxx.cxx.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/models/chatterbox-gen.cpp:1,
                 from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_0_cxx.cxx:4:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[404/615] Building CXX object common/CMakeFiles/llama-common.dir/jinja/value.cpp.o
[405/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-image.cpp.o
[406/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_3_cxx.cxx.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/models/fish-s2-spkenc.cpp:1,
                 from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_3_cxx.cxx:4:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/build/tools/mtmd/CMakeFiles/mtmd.dir/Unity/unity_3_cxx.cxx:40:
/build/source/tools/mtmd/models/soprano.cpp: In member function 'virtual ggml_cgraph* mtmd_graph_soprano::build()':
/build/source/tools/mtmd/models/soprano.cpp:14:83: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   14 |     cur = ggml_interpolate(ctx0, cur, n_up, n_inp, 1, 1, GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ALIGN_CORNERS);
      |                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[407/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-audio.cpp.o
[408/615] Linking CXX shared library bin/libllama-common.so.1.1.1
[409/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-helper-video-ffmpeg.cpp.o
[410/615] Creating library symlink bin/libllama-common.so.1 bin/libllama-common.so
[411/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-graph.cpp.o
In file included from /build/source/tools/mtmd/mtmd-graph.cpp:1:
/build/source/tools/mtmd/mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[412/615] Provisioning UI assets
-- UI: using pre-built assets from /build/source/ui/apps/chat/dist
-- UI: gzip compression applied (/build/source/build/ui/apps/chat/ui-gzip/_gzip)
-- UI: embedded 293 assets
[413/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-subcontext.cpp.o
In file included from /build/source/tools/mtmd/mtmd-subcontext.cpp:2:
/build/source/tools/mtmd/mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[414/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd.cpp.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/mtmd.cpp:2:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[415/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-helper-gen.cpp.o
[416/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-chat.cpp.o
[417/615] Building CXX object ui/apps/chat/CMakeFiles/llama-ui.dir/ui.cpp.o
[418/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-queue.cpp.o
[419/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-model.cpp.o
In file included from /build/source/tools/mtmd/models/models.h:3,
                 from /build/source/tools/mtmd/mtmd-model.cpp:3:
/build/source/tools/mtmd/models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[420/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-task.cpp.o
[421/615] Building CXX object tools/mtmd/CMakeFiles/mtmd.dir/mtmd-helper.cpp.o
[422/615] Linking CXX shared library bin/libmtmd.so.1.1.1
[423/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-common.cpp.o
[424/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-stream.cpp.o
[425/615] Creating library symlink bin/libmtmd.so.1 bin/libmtmd.so
[426/615] Linking CXX static library ui/apps/chat/libllama-ui.a
[427/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-decision.cpp.o
[428/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-mcp.cpp.o
[429/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-realtime.cpp.o
[430/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-schema.cpp.o
[431/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-slot-sched.cpp.o
[432/615] Building CXX object tools/server/CMakeFiles/llama-server-impl.dir/server-connect.cpp.o
[433/615] Building CXX object tools/batched-bench/CMakeFiles/llama-batched-bench-impl.dir/batched-bench.cpp.o
[434/615] Building CXX object tools/server/CMakeFiles/llama-server-impl.dir/server-models-sched.cpp.o
[435/615] Building CXX object tools/server/CMakeFiles/llama-server-impl.dir/server.cpp.o
[436/615] Building CXX object tools/server/CMakeFiles/llama-server-impl.dir/server-http.cpp.o
[437/615] Building CXX object tests/CMakeFiles/gguf-model-data.dir/gguf-model-data.cpp.o
[438/615] Building CXX object tools/quantize/CMakeFiles/llama-quantize-impl.dir/quantize.cpp.o
[439/615] Building CXX object tools/completion/CMakeFiles/llama-completion-impl.dir/completion.cpp.o
[440/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-context.cpp.o
[441/615] Building CXX object tools/cli/CMakeFiles/llama-cli-impl.dir/cli.cpp.o
[442/615] Building CXX object tools/server/CMakeFiles/server-context.dir/server-tools.cpp.o
[443/615] Linking CXX static library tools/server/libserver-context.a
[444/615] Building CXX object tools/perplexity/CMakeFiles/llama-perplexity-impl.dir/perplexity.cpp.o
[445/615] Building CXX object tools/fit-params/CMakeFiles/llama-fit-params-impl.dir/fit-params.cpp.o
[446/615] Building CXX object tests/CMakeFiles/test-tokenizer-0.dir/test-tokenizer-0.cpp.o
[447/615] Building CXX object tools/cli/CMakeFiles/llama-cli-impl.dir/cli-client.cpp.o
[448/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/test-case.cpp.o
[449/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/test-log.cpp.o
[450/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/cases-rs.cpp.o
[451/615] Building CXX object tools/server/CMakeFiles/llama-server-impl.dir/server-models.cpp.o
[452/615] Linking CXX shared library bin/libllama-server-impl.so
[453/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/cases-kv.cpp.o
[454/615] Building CXX object tests/CMakeFiles/test-unicode.dir/test-unicode.cpp.o
[455/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/test-llama-context.cpp.o
[456/615] Building CXX object tools/cli/CMakeFiles/llama-cli-impl.dir/cli-context.cpp.o
[457/615] Building CXX object tests/CMakeFiles/test-sampling.dir/test-sampling.cpp.o
[458/615] Building CXX object tests/CMakeFiles/test-reasoning-budget.dir/test-reasoning-budget.cpp.o
[459/615] Building CXX object tools/llama-bench/CMakeFiles/llama-bench-impl.dir/llama-bench.cpp.o
[460/615] Building CXX object tests/CMakeFiles/test-grammar-parser.dir/test-grammar-parser.cpp.o
[461/615] Building CXX object tests/CMakeFiles/test-llama-grammar.dir/test-llama-grammar.cpp.o
[462/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/test-runner.cpp.o
[463/615] Building CXX object tests/CMakeFiles/test-kv-cache.dir/test-kv-cache.cpp.o
[464/615] Building CXX object tests/CMakeFiles/test-grammar-integration.dir/test-grammar-integration.cpp.o
[465/615] Building CXX object tests/CMakeFiles/test-llama-context.dir/llama-context/test-util.cpp.o
[466/615] Building CXX object tests/CMakeFiles/test-gbnf-validator.dir/test-gbnf-validator.cpp.o
[467/615] Building CXX object tests/CMakeFiles/test-tokenizer-1-bpe.dir/test-tokenizer-1-bpe.cpp.o
[468/615] Building CXX object tests/CMakeFiles/test-tokenizer-1-spm.dir/test-tokenizer-1-spm.cpp.o
[469/615] Building CXX object tests/CMakeFiles/test-speculative-rejection-sampling.dir/test-speculative-rejection-sampling.cpp.o
[470/615] Building CXX object tests/CMakeFiles/test-json-schema-to-grammar.dir/test-json-schema-to-grammar.cpp.o
[471/615] Building CXX object tests/CMakeFiles/test-chat-peg-parser.dir/peg-parser/simple-tokenize.cpp.o
[472/615] Building CXX object tests/CMakeFiles/test-fusion.dir/test-fusion.cpp.o
[473/615] Building CXX object tests/CMakeFiles/test-fp8.dir/test-fp8.cpp.o
[474/615] Building CXX object tests/CMakeFiles/test-batch-alloc.dir/test-batch-alloc.cpp.o
[475/615] Building CXX object tests/CMakeFiles/test-llama-archs.dir/test-llama-archs.cpp.o
[476/615] Building CXX object tests/CMakeFiles/test-server-component.dir/test-server-component.cpp.o
[477/615] Building CXX object tests/CMakeFiles/test-log.dir/test-log.cpp.o
[478/615] Building CXX object tests/CMakeFiles/test-chat-template.dir/test-chat-template.cpp.o
[479/615] Building CXX object tests/CMakeFiles/test-json-schema.dir/test-json-schema.cpp.o
[480/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/simple-tokenize.cpp.o
[481/615] Building CXX object tests/CMakeFiles/test-chat-analysis.dir/test-chat-analysis.cpp.o
[482/615] Building CXX object tests/CMakeFiles/test-chat-peg-parser.dir/test-chat-peg-parser.cpp.o
[483/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/test-json-parser.cpp.o
[484/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/test-peg-parser.cpp.o
[485/615] Building CXX object tests/CMakeFiles/test-thread-safety.dir/test-thread-safety.cpp.o
[486/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/test-basic.cpp.o
[487/615] Building CXX object tests/CMakeFiles/test-chat-auto-parser.dir/test-chat-auto-parser.cpp.o
[488/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/test-python-dict-parser.cpp.o
[489/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/test-gbnf-generation.cpp.o
[490/615] Building CXX object tests/CMakeFiles/test-opt.dir/test-opt.cpp.o
[491/615] Building CXX object tests/CMakeFiles/test-arg-parser.dir/test-arg-parser.cpp.o
[492/615] Building CXX object tests/CMakeFiles/test-peg-parser.dir/peg-parser/test-unicode.cpp.o
[493/615] Building CXX object tests/CMakeFiles/test-sleep.dir/test-sleep.cpp.o
[494/615] Building CXX object tests/CMakeFiles/test-backend-tensor.dir/test-backend-tensor.cpp.o
[495/615] Building CXX object tests/CMakeFiles/test-llama-mmap.dir/__/src/llama-impl.cpp.o
[496/615] Building CXX object tests/CMakeFiles/test-backend-sched.dir/test-backend-sched.cpp.o
[497/615] Building CXX object tests/CMakeFiles/test-llama-mmap.dir/__/src/llama-mmap.cpp.o
[498/615] Building CXX object tests/CMakeFiles/test-tiled-mulmat.dir/test-tiled-mulmat.cpp.o
[499/615] Building CXX object tests/CMakeFiles/test-model-load-cancel.dir/test-model-load-cancel.cpp.o
[500/615] Building CXX object tests/CMakeFiles/test-llama-mmap.dir/test-llama-mmap.cpp.o
[501/615] Building C object tests/CMakeFiles/test-mtmd-c-api.dir/test-mtmd-c-api.c.o
[502/615] Building CXX object tests/CMakeFiles/test-quantize-target.dir/test-quantize-target.cpp.o
[503/615] Linking CXX static library tests/libgguf-model-data.a
[504/615] Building CXX object tests/CMakeFiles/test-autorelease.dir/test-autorelease.cpp.o
[505/615] Building CXX object tests/CMakeFiles/test-gguf-model-data.dir/test-gguf-model-data.cpp.o
[506/615] Building CXX object tests/CMakeFiles/test-model-resolution.dir/test-model-resolution.cpp.o
[507/615] Building C object tests/CMakeFiles/test-c.dir/test-c.c.o
[508/615] Building CXX object tests/CMakeFiles/test-quant-type-selection.dir/test-quant-type-selection.cpp.o
[509/615] Building CXX object tests/CMakeFiles/test-jinja.dir/test-jinja.cpp.o
[510/615] Linking CXX shared library bin/libllama-batched-bench-impl.so
[511/615] Building CXX object tools/batched-bench/CMakeFiles/llama-batched-bench.dir/main.cpp.o
[512/615] Building CXX object tests/CMakeFiles/test-alloc.dir/test-alloc.cpp.o
[513/615] Building CXX object tests/CMakeFiles/test-gguf.dir/test-gguf.cpp.o
[514/615] Linking CXX shared library bin/libllama-bench-impl.so
[515/615] Building CXX object tools/llama-bench/CMakeFiles/llama-bench.dir/main.cpp.o
[516/615] Linking CXX shared library bin/libllama-completion-impl.so
[517/615] Building CXX object tools/completion/CMakeFiles/llama-completion.dir/main.cpp.o
[518/615] Linking CXX shared library bin/libllama-perplexity-impl.so
[519/615] Building CXX object tools/perplexity/CMakeFiles/llama-perplexity.dir/main.cpp.o
[520/615] Linking CXX shared library bin/libllama-quantize-impl.so
[521/615] Building CXX object tools/quantize/CMakeFiles/llama-quantize.dir/main.cpp.o
[522/615] Linking CXX shared library bin/libllama-cli-impl.so
[523/615] Building CXX object tools/cli/CMakeFiles/llama-cli.dir/main.cpp.o
[524/615] Building CXX object tools/server/CMakeFiles/llama-server.dir/main.cpp.o
[525/615] Building CXX object tools/gguf-split/CMakeFiles/llama-gguf-split.dir/gguf-split.cpp.o
[526/615] Building CXX object tests/CMakeFiles/test-export-graph-ops.dir/test-export-graph-ops.cpp.o
[527/615] Building CXX object tests/CMakeFiles/test-backend-sampler.dir/test-backend-sampler.cpp.o
[528/615] Building CXX object tools/mtmd/CMakeFiles/llama-llava-cli.dir/deprecation-warning.cpp.o
[529/615] Building CXX object tools/mtmd/CMakeFiles/llama-gemma3-cli.dir/deprecation-warning.cpp.o
[530/615] Building CXX object tools/mtmd/CMakeFiles/llama-minicpmv-cli.dir/deprecation-warning.cpp.o
[531/615] Building CXX object tools/mtmd/CMakeFiles/llama-qwen2vl-cli.dir/deprecation-warning.cpp.o
[532/615] Building CXX object tools/tokenize/CMakeFiles/llama-tokenize.dir/tokenize.cpp.o
[533/615] Linking CXX shared library bin/libllama-fit-params-impl.so
[534/615] Building CXX object tools/fit-params/CMakeFiles/llama-fit-params.dir/main.cpp.o
[535/615] Building CXX object tests/CMakeFiles/test-chat.dir/test-chat.cpp.o
[536/615] Building CXX object app/CMakeFiles/llama-app.dir/llama.cpp.o
[537/615] Building CXX object tools/tts/CMakeFiles/llama-tts.dir/tts.cpp.o
[538/615] Building CXX object app/CMakeFiles/llama-app.dir/__/license.cpp.o
[539/615] Linking CXX executable bin/test-tokenizer-0
[540/615] Linking CXX executable bin/test-llama-context
[541/615] Building CXX object tools/results/CMakeFiles/llama-results.dir/results.cpp.o
[542/615] Building CXX object tools/mtmd/CMakeFiles/llama-mtmd-debug.dir/debug/mtmd-debug.cpp.o
[543/615] Linking CXX executable bin/test-unicode
[544/615] Linking CXX executable bin/test-sampling
[545/615] Linking CXX executable bin/test-grammar-parser
[546/615] Linking CXX executable bin/test-reasoning-budget
[547/615] Linking CXX executable bin/test-grammar-integration
[548/615] Linking CXX executable bin/test-llama-grammar
[549/615] Linking CXX executable bin/test-batch-alloc
[550/615] Linking CXX executable bin/test-kv-cache
[551/615] Linking CXX executable bin/test-chat
[552/615] Linking CXX executable bin/test-server-component
[553/615] Linking CXX executable bin/test-gbnf-validator
[554/615] Linking CXX executable bin/test-json-schema-to-grammar
[555/615] Linking CXX executable bin/test-tokenizer-1-bpe
[556/615] Linking CXX executable bin/test-llama-archs
[557/615] Linking CXX executable bin/test-tokenizer-1-spm
[558/615] Linking CXX executable bin/test-fp8
[559/615] Linking CXX executable bin/test-fusion
[560/615] Linking CXX executable bin/test-speculative-rejection-sampling
[561/615] Linking CXX executable bin/test-chat-peg-parser
[562/615] Linking CXX executable bin/test-json-schema
[563/615] Linking CXX executable bin/test-jinja
[564/615] Linking CXX executable bin/test-chat-auto-parser
[565/615] Linking CXX executable bin/test-chat-analysis
[566/615] Linking CXX executable bin/test-chat-template
[567/615] Building CXX object app/CMakeFiles/llama-app.dir/download.cpp.o
[568/615] Linking CXX executable bin/test-log
[569/615] Linking CXX executable bin/test-thread-safety
[570/615] Linking CXX executable bin/test-peg-parser
[571/615] Linking CXX executable bin/test-arg-parser
[572/615] Linking CXX executable bin/test-quantize-target
[573/615] Linking CXX executable bin/test-opt
[574/615] Linking CXX executable bin/test-backend-tensor
[575/615] Linking CXX executable bin/test-sleep
[576/615] Linking CXX executable bin/test-model-resolution
[577/615] Linking CXX executable bin/test-backend-sched
[578/615] Linking CXX executable bin/test-llama-mmap
[579/615] Linking CXX executable bin/test-tiled-mulmat
[580/615] Linking CXX executable bin/test-model-load-cancel
[581/615] Linking CXX executable bin/test-autorelease
[582/615] Linking C executable bin/test-mtmd-c-api
[583/615] Linking CXX executable bin/test-backend-sampler
[584/615] Linking C executable bin/test-c
[585/615] Linking CXX executable bin/test-gguf
[586/615] Linking CXX executable bin/test-gguf-model-data
[587/615] Linking CXX executable bin/test-alloc
[588/615] Linking CXX executable bin/test-quant-type-selection
[589/615] Linking CXX executable bin/test-export-graph-ops
[590/615] Linking CXX executable bin/llama-batched-bench
[591/615] Linking CXX executable bin/llama-gguf-split
[592/615] Linking CXX executable bin/llama-bench
[593/615] Linking CXX executable bin/llama-perplexity
[594/615] Linking CXX executable bin/llama-quantize
[595/615] Linking CXX executable bin/llama-completion
[596/615] Linking CXX executable bin/llama-cli
[597/615] Linking CXX executable bin/llama-llava-cli
[598/615] Linking CXX executable bin/llama-tts
[599/615] Linking CXX executable bin/llama-tokenize
[600/615] Linking CXX executable bin/llama-server
[601/615] Linking CXX executable bin/llama-minicpmv-cli
[602/615] Linking CXX executable bin/llama-gemma3-cli
[603/615] Linking CXX executable bin/llama-qwen2vl-cli
[604/615] Linking CXX executable bin/llama-mtmd-debug
[605/615] Linking CXX executable bin/llama-results
[606/615] Linking CXX executable bin/llama-fit-params
[607/615] Linking CXX executable bin/llama
[608/615] Building CXX object tools/imatrix/CMakeFiles/llama-imatrix.dir/imatrix.cpp.o
[609/615] Linking CXX executable bin/llama-imatrix
[610/615] Building CXX object tools/mtmd/CMakeFiles/llama-mtmd-cli.dir/mtmd-cli.cpp.o
[611/615] Linking CXX executable bin/llama-mtmd-cli
[612/615] Building CXX object tests/CMakeFiles/test-mtmd-impl.dir/test-mtmd-impl.cpp.o
In file included from /build/source/tools/mtmd/./models/models.h:3,
                 from /build/source/tests/test-mtmd-impl.cpp:11:
/build/source/tools/mtmd/./models/../mtmd-graph.h:12:62: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
   12 | #define DEFAULT_INTERPOLATION_MODE (GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tools/mtmd/./models/../mtmd-graph.h:84:76: note: in expansion of macro 'DEFAULT_INTERPOLATION_MODE'
   84 |     ggml_tensor * resize_position_embeddings(uint32_t interpolation_mode = DEFAULT_INTERPOLATION_MODE);
      |                                                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
[613/615] Linking CXX executable bin/test-mtmd-impl
[614/615] Building CXX object tests/CMakeFiles/test-backend-ops.dir/test-backend-ops.cpp.o
/build/source/tests/test-backend-ops.cpp: In function 'std::string var_to_str(ggml_scale_mode)':
/build/source/tests/test-backend-ops.cpp:468:14: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
  468 |     if (mode & GGML_SCALE_FLAG_ALIGN_CORNERS) {
      |         ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp:471:14: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
  471 |     if (mode & GGML_SCALE_FLAG_ANTIALIAS) {
      |         ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp: In function 'std::vector<std::unique_ptr<test_case> > make_test_cases_eval()':
/build/source/tests/test-backend-ops.cpp:14997:151: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
14997 |     for (ggml_scale_mode mode : {GGML_SCALE_MODE_NEAREST, GGML_SCALE_MODE_BILINEAR, GGML_SCALE_MODE_BICUBIC, ggml_scale_mode(GGML_SCALE_MODE_BILINEAR | GGML_SCALE_FLAG_ANTIALIAS)}) {
      |                                                                                                                              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp:15004:123: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
15004 |         test_cases.emplace_back(new test_interpolate(GGML_TYPE_F32, {2, 5, 7, 11}, {5, 7, 11, 13}, (ggml_scale_mode)(mode | GGML_SCALE_FLAG_ALIGN_CORNERS)));
      |                                                                                                                      ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp:15005:120: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
15005 |         test_cases.emplace_back(new test_interpolate(GGML_TYPE_F32, {1, 4, 3, 2}, {2, 8, 3, 2}, (ggml_scale_mode)(mode | GGML_SCALE_FLAG_ALIGN_CORNERS)));
      |                                                                                                                   ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp:15006:120: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
15006 |         test_cases.emplace_back(new test_interpolate(GGML_TYPE_F32, {4, 1, 3, 2}, {1, 1, 3, 2}, (ggml_scale_mode)(mode | GGML_SCALE_FLAG_ALIGN_CORNERS)));
      |                                                                                                                   ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/tests/test-backend-ops.cpp:15007:128: warning: bitwise operation between different enumeration types 'ggml_scale_mode' and 'ggml_scale_flag' is deprecated [-Wdeprecated-enum-enum-conversion]
15007 |         test_cases.emplace_back(new test_interpolate(GGML_TYPE_F32, {64, 48, 48, 1}, {156, 104, 64, 1}, (ggml_scale_mode)(mode | GGML_SCALE_FLAG_ALIGN_CORNERS), {2, 0, 1, 3}));
      |                                                                                                                           ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[615/615] Linking CXX executable bin/test-backend-ops
buildPhase completed in 22 minutes 53 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing ctestCheckHook
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
ctest flags: -j8 --output-on-failure --exclude-from-file /build/.ctest-excluded-tests
Test project /build/source/build
      Start 29: test-generate-fp8-models
      Start 31: test-generate-fp8-kv-models
      Start 33: test-generate-models
      Start 34: test-generate-speculative-target
      Start  1: test-tokenizer-0-bert-bge
      Start  2: test-tokenizer-0-command-r
      Start  3: test-tokenizer-0-deepseek-coder
      Start  4: test-tokenizer-0-deepseek-llm
 1/59 Test  #1: test-tokenizer-0-bert-bge .............   Passed    0.31 sec
      Start  5: test-tokenizer-0-falcon
 2/59 Test  #3: test-tokenizer-0-deepseek-coder .......   Passed    0.35 sec
      Start  6: test-tokenizer-0-gemma-4
 3/59 Test  #5: test-tokenizer-0-falcon ...............   Passed    0.40 sec
      Start  7: test-tokenizer-0-gpt-2
 4/59 Test  #4: test-tokenizer-0-deepseek-llm .........   Passed    0.84 sec
      Start  8: test-tokenizer-0-llama-bpe
 5/59 Test  #7: test-tokenizer-0-gpt-2 ................   Passed    0.30 sec
      Start  9: test-tokenizer-0-llama-spm
 6/59 Test  #9: test-tokenizer-0-llama-spm ............   Passed    0.19 sec
      Start 10: test-tokenizer-0-mpt
 7/59 Test #34: test-generate-speculative-target ......   Passed    1.23 sec
      Start 11: test-tokenizer-0-phi-3
 8/59 Test #29: test-generate-fp8-models ..............   Passed    1.25 sec
      Start 12: test-tokenizer-0-qwen2
 9/59 Test #31: test-generate-fp8-kv-models ...........   Passed    1.41 sec
      Start 13: test-tokenizer-0-qwen35
10/59 Test #11: test-tokenizer-0-phi-3 ................   Passed    0.20 sec
      Start 14: test-tokenizer-0-refact
11/59 Test #10: test-tokenizer-0-mpt ..................   Passed    0.36 sec
      Start 15: test-tokenizer-0-starcoder
12/59 Test  #2: test-tokenizer-0-command-r ............   Passed    1.86 sec
      Start 17: test-unicode
13/59 Test #14: test-tokenizer-0-refact ...............   Passed    0.45 sec
      Start 18: test-sampling
14/59 Test #17: test-unicode ..........................   Passed    0.04 sec
      Start 19: test-reasoning-budget
15/59 Test #19: test-reasoning-budget .................   Passed    0.03 sec
      Start 20: test-grammar-parser
16/59 Test  #8: test-tokenizer-0-llama-bpe ............   Passed    1.11 sec
      Start 21: test-grammar-integration
17/59 Test #20: test-grammar-parser ...................   Passed    0.03 sec
      Start 22: test-llama-grammar
18/59 Test #22: test-llama-grammar ....................   Passed    0.01 sec
      Start 23: test-batch-alloc
19/59 Test #23: test-batch-alloc ......................   Passed    0.02 sec
      Start 24: test-kv-cache
20/59 Test #15: test-tokenizer-0-starcoder ............   Passed    0.43 sec
      Start 25: test-chat
21/59 Test #24: test-kv-cache .........................   Passed    0.10 sec
      Start 26: test-server-component
22/59 Test #21: test-grammar-integration ..............   Passed    0.34 sec
      Start 27: test-json-schema-to-grammar
23/59 Test #26: test-server-component .................   Passed    0.19 sec
      Start 28: test-tokenizer-1-llama-spm
24/59 Test #12: test-tokenizer-0-qwen2 ................   Passed    1.07 sec
      Start 30: test-fp8-requantize
25/59 Test #27: test-json-schema-to-grammar ...........   Passed    0.09 sec
      Start 32: test-fp8-kv
26/59 Test #13: test-tokenizer-0-qwen35 ...............   Passed    1.23 sec
      Start 35: test-speculative-rejection-sampling
27/59 Test  #6: test-tokenizer-0-gemma-4 ..............   Passed    2.35 sec
      Start 37: test-chat-peg-parser
28/59 Test #32: test-fp8-kv ...........................   Passed    0.58 sec
      Start 38: test-jinja
29/59 Test #37: test-chat-peg-parser ..................   Passed    0.26 sec
      Start 39: test-jinja-py
30/59 Test #35: test-speculative-rejection-sampling ...   Passed    0.80 sec
      Start 42: test-json-schema
31/59 Test #42: test-json-schema ......................   Passed    0.10 sec
      Start 43: test-chat-auto-parser
32/59 Test #28: test-tokenizer-1-llama-spm ............   Passed    1.84 sec
      Start 44: test-chat-template
33/59 Test #38: test-jinja ............................   Passed    1.31 sec
      Start 45: test-log
34/59 Test #45: test-log ..............................   Passed    0.10 sec
      Start 46: test-peg-parser
35/59 Test #44: test-chat-template ....................   Passed    0.27 sec
      Start 51: test-quantize-target
36/59 Test #46: test-peg-parser .......................   Passed    0.07 sec
      Start 52: test-model-resolution
37/59 Test #33: test-generate-models ..................   Passed    5.64 sec
      Start 36: test-llama-context
38/59 Test #43: test-chat-auto-parser .................   Passed    2.28 sec
      Start 53: test-opt
39/59 Test #18: test-sampling .........................   Passed    4.28 sec
      Start 54: test-backend-tensor
40/59 Test #54: test-backend-tensor ...................   Passed    0.09 sec
      Start 55: test-sleep
41/59 Test #55: test-sleep ............................   Passed    0.20 sec
      Start 56: test-backend-sched
42/59 Test #56: test-backend-sched ....................   Passed    0.09 sec
      Start 57: test-llama-mmap
43/59 Test #52: test-model-resolution .................   Passed    5.00 sec
      Start 58: test-tiled-mulmat
44/59 Test #57: test-llama-mmap .......................***Failed    4.80 sec
impl: file '/build/test-llama-mmap-5253403578068.bin' opened with direct I/O (alignment: 4096 bytes)
read_raw_unsafe: file '/build/test-llama-mmap-5253403578068.bin' falling back to buffered I/O due to Invalid argument
test_pattern
test_pattern (2 assertion(s))                                                   [PASS]
write_test_file
write_test_file                                                                 [PASS]
llama_file.buffered
llama_file.buffered (238 assertion(s))                                          [PASS]
llama_file.direct
ASSERT EQUAL FAILED : I/O mode after read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERimpl: file '/build/test-llama-mmap-5253403578068.bin' opened with direct I/O (alignment: 4096 bytes)
T EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after sequential read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after unsafe read
  expected: 1
  actual  : 0
ASSERT EQUAL FAILED : I/O mode after unsafe EOF read
  expected: 1
  actual  : 0
llama_file.direct (74 of 238 assertion(s) failed)                               [FAIL]
llama_file.direct_fallback
llama_file.direct_fallback (6 assertion(s))                                     [PASS]
llama_mmap
llama_mmap (5 assertion(s))                                                     [PASS]

tests      : 6
assertions : 489
failures   : 74
exceptions : 0
skipped    : 0

      Start 59: test-model-load-cancel
45/59 Test #59: test-model-load-cancel ................   Passed    0.04 sec
      Start 60: test-autorelease
46/59 Test #60: test-autorelease ......................   Passed    0.04 sec
      Start 61: test-backend-sampler
47/59 Test #61: test-backend-sampler ..................   Passed    0.04 sec
      Start 62: test-mtmd-c-api
48/59 Test #62: test-mtmd-c-api .......................   Passed    0.03 sec
      Start 64: test-gguf-model-data
49/59 Test #64: test-gguf-model-data ..................   Passed    0.07 sec
      Start 65: test-quant-type-selection
50/59 Test #65: test-quant-type-selection .............   Passed    0.05 sec
      Start 66: test-gguf
51/59 Test #66: test-gguf .............................   Passed    0.47 sec
      Start 67: test-alloc
52/59 Test #67: test-alloc ............................   Passed    0.02 sec
53/59 Test #25: test-chat .............................   Passed   10.91 sec
54/59 Test #53: test-opt ..............................   Passed    9.71 sec
55/59 Test #30: test-fp8-requantize ...................   Passed   16.30 sec
56/59 Test #58: test-tiled-mulmat .....................   Passed   63.37 sec
57/59 Test #36: test-llama-context ....................   Passed  100.56 sec
58/59 Test #39: test-jinja-py .........................   Passed  143.96 sec
59/59 Test #51: test-quantize-target ..................   Passed  159.15 sec
[31m
98% tests passed, 1 tests failed out of 59
[0m
Label Time Summary:
behavior                  =  44.03 sec*proc (38 tests)
behavior backend          =   0.02 sec*proc (1 test)
main                      =   2.41 sec*proc (5 tests)
main behavior backend     = 357.96 sec*proc (9 tests)
model behavior            =   0.20 sec*proc (4 tests)
model behavior backend    =   0.04 sec*proc (1 test)
python behavior           = 143.96 sec*proc (1 test)

Total Test time (real) = 163.57 sec

The following tests FAILED:
[31m	 57 - test-llama-mmap (Failed)                          behavior
[0mErrors while running CTest

```
yea i got hit with the filesystem problem. I was using bcachefs for context. I didn't dare to blame my filesystem for this because the test with:

`dd if=/dev/urandom of=testfile bs=4k count=100 oflag=direct ` stil works.

are you using filesystem other than bcachefs?
