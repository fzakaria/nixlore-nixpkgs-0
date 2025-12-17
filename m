From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aonsoku_0.9.1_=E2=86=92_0.10.2?=
Date: Wed, 17 Dec 2025 22:45:01 +0000
Message-ID: <471723.c3667489032@nixpkgs.nixlore.dev>
In-Reply-To: <471723@nixpkgs.nixlore.dev>
References: <471723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471723#issuecomment-3667489032
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed the code here https://github.com/autrimpo/nixpkgs/tree/aonsoku-electron

Build log:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/192gjyqspj688ka81m8i7hnrm9mhqjgp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Using fetcherVersion: 2
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
Packages: +901

Progress: resolved 1, reused 0, downloaded 0, added 0
Progress: resolved 901, reused 339, downloaded 0, added 0
Progress: resolved 901, reused 616, downloaded 0, added 0
Progress: resolved 901, reused 891, downloaded 0, added 0
Progress: resolved 901, reused 899, downloaded 0, added 119
Progress: resolved 901, reused 901, downloaded 0, added 361
Progress: resolved 901, reused 901, downloaded 0, added 657
Progress: resolved 901, reused 901, downloaded 0, added 894
Progress: resolved 901, reused 901, downloaded 0, added 901, done

dependencies:
+ @chriscodesthings/random-css-hex-color 1.1.0
+ @electron-toolkit/preload 3.0.1
+ @electron-toolkit/utils 4.0.0
+ @hookform/resolvers 3.10.0
+ @radix-ui/react-alert-dialog 1.1.6
+ @radix-ui/react-aspect-ratio 1.1.2
+ @radix-ui/react-avatar 1.1.3
+ @radix-ui/react-checkbox 1.1.4
+ @radix-ui/react-collapsible 1.1.3
+ @radix-ui/react-context-menu 2.2.6
+ @radix-ui/react-dialog 1.1.6
+ @radix-ui/react-dropdown-menu 2.1.6
+ @radix-ui/react-hover-card 1.1.15
+ @radix-ui/react-label 2.1.2
+ @radix-ui/react-menubar 1.1.6
+ @radix-ui/react-popover 1.1.6
+ @radix-ui/react-scroll-area 1.2.3
+ @radix-ui/react-select 2.1.6
+ @radix-ui/react-separator 1.1.2
+ @radix-ui/react-slider 1.2.3
+ @radix-ui/react-slot 1.1.2
+ @radix-ui/react-switch 1.1.3
+ @radix-ui/react-tabs 1.1.3
+ @radix-ui/react-tooltip 1.1.8
+ @tanstack/react-query 5.71.10
+ @tanstack/react-table 8.21.2
+ @tanstack/react-virtual 3.13.6
+ @virtual-grid/react 2.0.3
+ bufferutil 4.0.9
+ class-variance-authority 0.7.1
+ clsx 2.1.1
+ cmdk 1.1.1
+ crypto-js 4.2.0
+ dayjs 1.11.13
+ discord-rpc 4.0.1
+ electron-dl 4.0.0
+ electron-store 10.0.1
+ electron-updater 6.6.2
+ embla-carousel-autoplay 8.6.0
+ embla-carousel-react 8.6.0
+ fast-average-color 9.5.0
+ html-to-text 9.0.5
+ i18next 23.16.8
+ i18next-browser-languagedetector 8.0.4
+ idb-keyval 6.2.2
+ immer 10.1.1
+ linkify-it 5.0.0
+ lodash 4.17.21
+ lucide-react 0.555.0
+ react 18.3.1
+ react-country-flag 3.1.0
+ react-device-detect 2.2.3
+ react-dom 18.3.1
+ react-fast-marquee 1.6.5
+ react-hook-form 7.55.0
+ react-hotkeys-hook 4.6.1
+ react-i18next 14.1.3
+ react-lazy-load-image-component 1.6.3
+ react-lrc 3.2.1
+ react-markdown 9.1.0
+ react-router-dom 6.30.0
+ react-toastify 10.0.6
+ remark-gfm 4.0.1
+ standardized-audio-context 25.3.77
+ tailwind-extended-shadows 0.4.1
+ tailwind-extended-shadows-merge 0.2.2
+ tailwind-merge 2.6.0
+ tailwindcss-animate 1.0.7
+ use-debounce 10.0.4
+ utf-8-validate 6.0.5
+ vaul 0.9.9
+ yet-another-react-lightbox 3.22.0
+ zod 3.24.2
+ zustand 4.5.6

devDependencies:
+ @biomejs/biome 2.0.6
+ @electron-toolkit/tsconfig 1.0.1
+ @types/crypto-js 4.2.2
+ @types/discord-rpc 4.0.1
+ @types/html-to-text 9.0.4
+ @types/linkify-it 5.0.0
+ @types/lodash 4.17.16
+ @types/node 22.14.0
+ @types/react 18.3.20
+ @types/react-dom 18.3.6
+ @types/react-lazy-load-image-component 1.6.4
+ @vitejs/plugin-react 4.3.4
+ autoprefixer 10.4.21
+ cypress 13.17.0
+ cypress-real-events 1.14.0
+ electron 39.2.4
+ electron-builder 26.3.2
+ electron-vite 3.1.0
+ husky 9.1.7
+ postcss 8.5.3
+ tailwindcss 3.4.17
+ terser 5.39.0
+ typescript 5.8.2
+ vite 6.2.6

Done in 2.2s using pnpm v9.15.9
Patching scripts
patching script interpreter paths in node_modules/@biomejs node_modules/@chriscodesthings node_modules/@electron-toolkit node_modules/@hookform node_modules/@radix-ui node_modules/@tanstack node_modules/@types node_modules/@virtual-grid node_modules/@vitejs node_modules/autoprefixer node_modules/bufferutil node_modules/class-variance-authority node_modules/clsx node_modules/cmdk node_modules/crypto-js node_modules/cypress node_modules/cypress-real-events node_modules/dayjs node_modules/discord-rpc node_modules/electron node_modules/electron-builder node_modules/electron-dl node_modules/electron-store node_modules/electron-updater node_modules/electron-vite node_modules/embla-carousel-autoplay node_modules/embla-carousel-react node_modules/fast-average-color node_modules/html-to-text node_modules/husky node_modules/i18next node_modules/i18next-browser-languagedetector node_modules/idb-keyval node_modules/immer node_modules/linkify-it node_modules/lodash node_modules/lucide-react node_modules/postcss node_modules/react node_modules/react-country-flag node_modules/react-device-detect node_modules/react-dom node_modules/react-fast-marquee node_modules/react-hook-form node_modules/react-hotkeys-hook node_modules/react-i18next node_modules/react-lazy-load-image-component node_modules/react-lrc node_modules/react-markdown node_modules/react-router-dom node_modules/react-toastify node_modules/remark-gfm node_modules/standardized-audio-context node_modules/tailwind-extended-shadows node_modules/tailwind-extended-shadows-merge node_modules/tailwind-merge node_modules/tailwindcss node_modules/tailwindcss-animate node_modules/terser node_modules/typescript node_modules/use-debounce node_modules/utf-8-validate node_modules/vaul node_modules/vite node_modules/yet-another-react-lightbox node_modules/zod node_modules/zustand node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm
node_modules/.bin/cypress: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/electron: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/install-app-deps: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/electron-vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/husky: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/electron-builder: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/biome: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.bin/autoprefixer: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron-toolkit+preload@3.0.1_electron@39.2.4/node_modules/@electron-toolkit/preload/node_modules/.bin/electron: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron@39.2.4/node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron@39.2.4/node_modules/electron/node_modules/.bin/extract-zip: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+get@2.0.3/node_modules/@electron/get/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/global-agent@3.0.0/node_modules/global-agent/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/semver@7.7.3/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/extract-zip@2.0.1_supports-color@8.1.1/node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron-toolkit+utils@4.0.0_electron@39.2.4/node_modules/@electron-toolkit/utils/node_modules/.bin/electron: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/loose-envify@1.4.0/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/react@18.3.1/node_modules/react/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/react-dom@18.3.1_react@18.3.1/node_modules/react-dom/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/scheduler@0.23.2/node_modules/scheduler/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/bufferutil@4.0.9/node_modules/bufferutil/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/bufferutil@4.0.9/node_modules/bufferutil/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/bufferutil@4.0.9/node_modules/bufferutil/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-gyp-build@4.8.4/node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.4/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.4/node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-addon-api@1.7.2/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/conf@13.1.0/node_modules/conf/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-updater@6.6.2/node_modules/electron-updater/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-updater@6.6.2/node_modules/electron-updater/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/semver@7.7.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/react-device-detect@2.2.3_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/react-device-detect/node_modules/.bin/ua-parser-js: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/react-i18next@14.1.3_i18next@23.16.8_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/react-i18next/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/ua-parser-js@1.0.40/node_modules/ua-parser-js/script/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tailwind-extended-shadows@0.4.1_tailwindcss@3.4.17/node_modules/tailwind-extended-shadows/node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwind-extended-shadows@0.4.1_tailwindcss@3.4.17/node_modules/tailwind-extended-shadows/node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17/node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tailwindcss@3.4.17/node_modules/tailwindcss/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17/node_modules/tailwindcss/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17/node_modules/tailwindcss/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.17/node_modules/tailwindcss/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/jiti@1.21.7/node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/postcss@8.5.3/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/postcss-import@15.1.0_postcss@8.5.3/node_modules/postcss-import/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/resolve@1.22.10/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/postcss-selector-parser@6.1.2/node_modules/postcss-selector-parser/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/yaml@2.7.1/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.5.3/node_modules/postcss-load-config/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/glob@10.4.5/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/cross-spawn@7.0.6/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tailwind-extended-shadows-merge@0.2.2_tailwind-extended-shadows@0.4.1_tailwindcss@3.4.17__tai_mrzq2wpi6r7hx3pydo2yabw2la/node_modules/tailwind-extended-shadows-merge/node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwind-extended-shadows-merge@0.2.2_tailwind-extended-shadows@0.4.1_tailwindcss@3.4.17__tai_mrzq2wpi6r7hx3pydo2yabw2la/node_modules/tailwind-extended-shadows-merge/node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@biomejs+biome@2.0.6/node_modules/@biomejs/biome/bin/biome: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@vitejs+plugin-react@4.3.4_vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1_/node_modules/@vitejs/plugin-react/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+core@7.26.10/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+core@7.26.10/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+core@7.26.10/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+generator@7.27.0/node_modules/@babel/generator/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+generator@7.27.0/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+parser@7.27.0/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@babel+helper-compilation-targets@7.27.0/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.27.0/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/browserslist@4.24.4/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/browserslist@4.24.4/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/jsesc@3.1.0/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/update-browserslist-db@1.1.3_browserslist@4.24.4/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/update-browserslist-db@1.1.3_browserslist@4.24.4/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+traverse@7.27.0/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@babel+template@7.27.0/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@types+babel__core@7.20.5/node_modules/@types/babel__core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@types+babel__template@7.4.4/node_modules/@types/babel__template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/esbuild@0.25.2/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1/node_modules/vite/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/rollup@4.39.0/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/jiti@2.6.1/node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/acorn@8.14.1/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/terser@5.39.0/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/terser@5.39.0/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/terser@5.39.0/node_modules/terser/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/autoprefixer@10.4.21_postcss@8.5.3/node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/autoprefixer@10.4.21_postcss@8.5.3/node_modules/autoprefixer/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss-animate@1.0.7_tailwindcss@3.4.17/node_modules/tailwindcss-animate/node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tailwindcss-animate@1.0.7_tailwindcss@3.4.17/node_modules/tailwindcss-animate/node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cypress@13.17.0/node_modules/cypress/bin/cypress: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/cypress@13.17.0/node_modules/cypress/node_modules/.bin/extract-zip: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cypress@13.17.0/node_modules/cypress/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cypress@13.17.0/node_modules/cypress/node_modules/.bin/tree-kill: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@cypress+request@3.0.8/node_modules/@cypress/request/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/http-signature@1.4.0/node_modules/http-signature/node_modules/.bin/sshpk-conv: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/http-signature@1.4.0/node_modules/http-signature/node_modules/.bin/sshpk-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/http-signature@1.4.0/node_modules/http-signature/node_modules/.bin/sshpk-verify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/sshpk@1.18.0/node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/sshpk@1.18.0/node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/sshpk@1.18.0/node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tough-cookie@5.1.2/node_modules/tough-cookie/node_modules/.bin/tldts: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/tldts@6.1.85/node_modules/tldts/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/uuid@8.3.2/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tree-kill@1.2.2/node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/cypress-real-events@1.14.0_cypress@13.17.0/node_modules/cypress-real-events/node_modules/.bin/cypress: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-osx-flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-fuses: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-osx-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-rebuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.3.2_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+asar@3.4.1/node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+fuses@1.8.0/node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+osx-sign@1.3.3/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+osx-sign@1.3.3/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+rebuild@4.0.1/node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+rebuild@4.0.1/node_modules/@electron/rebuild/node_modules/.bin/node-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+rebuild@4.0.1/node_modules/@electron/rebuild/node_modules/.bin/read-binary-file-arch: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+rebuild@4.0.1/node_modules/@electron/rebuild/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-abi@4.24.0/node_modules/node-abi/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/semver@7.7.2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node-api-version@0.2.1/node_modules/node-api-version/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cacache@19.0.1/node_modules/cacache/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@npmcli+fs@4.0.0/node_modules/@npmcli/fs/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/glob@10.5.0/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/nopt@8.1.0/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/which@5.0.0/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/read-binary-file-arch@1.0.6/node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tar@6.2.1/node_modules/tar/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+universal@2.0.3/node_modules/@electron/universal/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/builder-util@26.3.1/node_modules/builder-util/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/js-yaml@4.1.1/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/semver@5.7.2/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/tiny-async-pool@1.3.0/node_modules/tiny-async-pool/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/dmg-builder/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/ejs@3.1.10/node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/ejs@3.1.10/node_modules/ejs/node_modules/.bin/jake: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/jake@10.9.4/node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash"
node_modules/.pnpm/jake@10.9.4/node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-fuses: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-osx-flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-osx-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/electron-rebuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/app-builder-lib@26.0.12_dmg-builder@26.3.2_electron-builder-squirrel-windows@26.0.12/node_modules/app-builder-lib/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+osx-sign@1.3.1/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+osx-sign@1.3.1/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+rebuild@3.7.0/node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+rebuild@3.7.0/node_modules/@electron/rebuild/node_modules/.bin/read-binary-file-arch: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+rebuild@3.7.0/node_modules/@electron/rebuild/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+rebuild@3.7.0/node_modules/@electron/rebuild/node_modules/.bin/node-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+asar@3.2.18/node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+node-gyp@https+++codeload.github.com+electron+node-gyp+tar.gz+06b29aafb7708acef8b3669835c8a7857ebc92d2/node_modules/@electron/node-gyp/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@npmcli+fs@2.1.2/node_modules/@npmcli/fs/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cacache@16.1.3/node_modules/cacache/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/cacache@16.1.3/node_modules/cacache/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@npmcli+move-file@2.0.1/node_modules/@npmcli/move-file/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@npmcli+move-file@2.0.1/node_modules/@npmcli/move-file/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/nopt@6.0.0/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node-abi@3.85.0/node_modules/node-abi/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/builder-util@26.0.11/node_modules/builder-util/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/builder-util@26.0.11/node_modules/builder-util/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/is-ci@3.0.1/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+universal@2.0.1/node_modules/@electron/universal/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/typescript@5.9.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/typescript@5.9.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron-publish@26.0.11/node_modules/electron-publish/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/mime@2.6.0/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/config-file-ts@0.2.8-rc1/node_modules/config-file-ts/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/config-file-ts@0.2.8-rc1/node_modules/config-file-ts/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/config-file-ts@0.2.8-rc1/node_modules/config-file-ts/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-winstaller@5.4.0/node_modules/electron-winstaller/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-winstaller@5.4.0/node_modules/electron-winstaller/node_modules/.bin/electron-windows-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/temp@0.9.4/node_modules/temp/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/temp@0.9.4/node_modules/temp/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/mkdirp@0.5.6/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron-publish@26.3.1/node_modules/electron-publish/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/@electron+windows-sign@1.2.2/node_modules/@electron/windows-sign/bin/electron-windows-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/@electron+windows-sign@1.2.2/node_modules/@electron/windows-sign/node_modules/.bin/postject: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/simple-update-notifier@2.0.0/node_modules/simple-update-notifier/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/postject@1.0.0-alpha.6/node_modules/postject/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron-vite@3.1.0_vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1_/node_modules/electron-vite/bin/electron-vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/electron-vite@3.1.0_vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1_/node_modules/electron-vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/electron-vite@3.1.0_vite@6.2.6_@types+node@22.14.0_jiti@2.6.1_terser@5.39.0_yaml@2.7.1_/node_modules/electron-vite/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/typescript@5.8.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/typescript@5.8.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/husky@9.1.7/node_modules/husky/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/rimraf@2.6.3/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/extract-zip: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/tree-kill: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/ua-parser-js: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/loose-envify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/uuid: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/electron-osx-flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/electron-osx-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/electron-fuses: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/electron-rebuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/read-binary-file-arch: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/jake: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/electron-windows-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/sshpk-conv: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/tldts: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/sshpk-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/sshpk-verify: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
node_modules/.pnpm/node_modules/.bin/postject: interpreter directive changed from "#!/bin/sh" to "/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh"
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> aonsoku@0.10.2 electron:build /build/source
> electron-vite build

vite v6.2.6 building SSR bundle for production...
✓ 545 modules transformed.
out/main/index.js  916.55 kB │ map: 1,982.95 kB
✓ built in 3.69s
vite v6.2.6 building SSR bundle for production...
✓ 3 modules transformed.
out/preload/index.mjs  3.78 kB │ map: 15.25 kB
✓ built in 111ms
vite v6.2.6 building for production...
<script src="/env-config.js"> in "/index.html" can't be bundled without type="module" attribute
✓ 3714 modules transformed.
out/renderer/index.html                                     1.98 kB
out/renderer/assets/lightbox-DRT7dAKZ.css                   5.52 kB
out/renderer/assets/vendor-CODoHMvC.css                    14.11 kB
out/renderer/assets/index-T1L0Z3Ro.css                    110.37 kB
out/renderer/assets/scrollPageToTop-WHsCYcia.js             0.18 kB
out/renderer/assets/empty-wrapper-BJoAgnmn.js               0.22 kB
out/renderer/assets/dot-CT2E7P8D.js                         0.22 kB
out/renderer/assets/collapsible-CgRGMihN.js                 0.35 kB
out/renderer/assets/gridTools-sj1_E2oR.js                   0.41 kB
out/renderer/assets/use-song-list-epa9biwC.js               0.46 kB
out/renderer/assets/textarea-DtA-NBO0.js                    0.52 kB
out/renderer/assets/cover-image-JC1dvW0Z.js                 0.53 kB
out/renderer/assets/convertSecondsToTime-C5C568BN.js        0.67 kB
out/renderer/assets/randomCSSHexColor-DpT97Wxd.js           0.71 kB
out/renderer/assets/popover-DANjf5-o.js                     0.81 kB
out/renderer/assets/action-button-D9eMlVrt.js               0.81 kB
out/renderer/assets/header-title-QS_1JM54.js                0.81 kB
out/renderer/assets/like-button-DNAAmYfR.js                 0.83 kB
out/renderer/assets/data-table-column-header-CvZSaM0A.js    1.11 kB
out/renderer/assets/error-page-D5zcVcJC.js                  1.12 kB
out/renderer/assets/app-title-I67FHqVH.js                   1.39 kB
out/renderer/assets/options-CholljvZ.js                     1.56 kB
out/renderer/assets/parseTexts-DjZrjPoO.js                  1.89 kB
out/renderer/assets/actions-CUeJiAmy.js                     1.94 kB
out/renderer/assets/use-podcast-playing-Dn1g55s0.js         2.03 kB
out/renderer/assets/form-BkGeNopo.js                        2.06 kB
out/renderer/assets/expandable-input-D9SK0jAK.js            2.11 kB
out/renderer/assets/podcasts-BmtWjGg5.js                    2.12 kB
out/renderer/assets/texts-WG8juznK.js                       2.14 kB
out/renderer/assets/card-CD-g8CDd.js                        2.15 kB
out/renderer/assets/song-title-DTCc0Nza.js                  2.26 kB
out/renderer/assets/episode-DyBUbxa4.js                     2.35 kB
out/renderer/assets/podcasts-BuJrd9HU.js                    2.70 kB
out/renderer/assets/songlist-DC-ONZq0.js                    3.65 kB
out/renderer/assets/playlist-DQxaIDr5.js                    3.73 kB
out/renderer/assets/list-Cb6siRGU.js                        3.99 kB
out/renderer/assets/songs-columns-BcPg_joD.js               4.28 kB
out/renderer/assets/list-D5q-FP9-.js                        4.61 kB
out/renderer/assets/image-header-BQF516ld.js                4.71 kB
out/renderer/assets/album-z_N1P1iC.js                       4.97 kB
out/renderer/assets/home-BLvd5Mb_.js                        5.21 kB
out/renderer/assets/podcast-CfJwASqp.js                     5.22 kB
out/renderer/assets/latest-episodes-BFvoZDkq.js             5.37 kB
out/renderer/assets/preview-list-D6RHtHJB.js                5.42 kB
out/renderer/assets/episode-card-BwUA5Scz.js                5.47 kB
out/renderer/assets/data-table-list-Ch5b320A.js             5.48 kB
out/renderer/assets/album-W2khXNLC.js                       6.08 kB
out/renderer/assets/login-DtlVS05L.js                       6.48 kB
out/renderer/assets/artist-cN4HojY7.js                      7.13 kB
out/renderer/assets/list-BRFBEUvQ.js                        7.24 kB
out/renderer/assets/list-BtOCfnE1.js                        7.47 kB
out/renderer/assets/equalizer-bars-BqsA8aHh.js              7.76 kB
out/renderer/assets/data-table-DAXc0ftZ.js                  8.40 kB
out/renderer/assets/play-button-BfI_oUCR.js                 8.55 kB
out/renderer/assets/radios-list-rh9m-u6c.js                 8.63 kB
out/renderer/assets/command-X-KQeo8n.js                    14.04 kB
out/renderer/assets/grid-view-wrapper-BCUmpuC5.js          14.05 kB
out/renderer/assets/lucide-CsCnfUbm.js                     17.61 kB
out/renderer/assets/embla-BfbsAs5s.js                      21.06 kB
out/renderer/assets/tailwind-84t1un2J.js                   21.76 kB
out/renderer/assets/lodash-DTo2Zy2b.js                     27.62 kB
out/renderer/assets/lightbox-C6WIbgT4.js                   28.75 kB
out/renderer/assets/date-time-CRe331P_.js                  38.00 kB
out/renderer/assets/i18n-Dh2nEoeN.js                       59.45 kB
out/renderer/assets/crypto-CYvqSIWo.js                     67.57 kB
out/renderer/assets/audio-context-DvChrLbc.js              85.60 kB
out/renderer/assets/forms-BjROXqpc.js                      87.39 kB
out/renderer/assets/tanstack-bDZFKQ_5.js                  103.29 kB
out/renderer/assets/formatters-VgNj7oDu.js                117.93 kB
out/renderer/assets/base-QJw7g_V8.js                      138.54 kB
out/renderer/assets/vendor-dom-QEU9RIMY.js                140.60 kB
out/renderer/assets/radix-BOeI1Qat.js                     151.37 kB
out/renderer/assets/markdown-CvYyWAHi.js                  154.59 kB
out/renderer/assets/vendor-C3pEBn4k.js                    175.97 kB
out/renderer/assets/index-D0EIarFF.js                     382.08 kB
✓ built in 7.94s
  • electron-builder  version=26.3.2 os=6.17.7
  • loaded configuration  file=/build/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • rebuilding native dependencies  dependencies=bufferutil@4.0.9, utf-8-validate@6.0.5, register-scheme@0.0.2 platform=linux arch=arm64
  ⨯ cannot execute  cause=exit status 1
                    errorOut=npm error code 1
    npm error path /build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate
    npm error command failed
    npm error command sh -c node-gyp-build
    npm error make: Entering directory '/build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/build'
    npm error   CXX(target) Release/obj.target/validation/src/validation.o
    npm error make: Leaving directory '/build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/build'
    npm error gyp info it worked if it ends with ok
    npm error gyp info using node-gyp@11.5.0
    npm error gyp info using node@22.21.1 | linux | arm64
    npm error gyp info find Python using Python version 3.13.9 found at "/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3"
    npm error gyp info spawn /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3
    npm error gyp info spawn args [
    npm error gyp info spawn args '/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/gyp/gyp_main.py',
    npm error gyp info spawn args 'binding.gyp',
    npm error gyp info spawn args '-f',
    npm error gyp info spawn args 'make',
    npm error gyp info spawn args '-I',
    npm error gyp info spawn args '/build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate/build/config.gypi',
    npm error gyp info spawn args '-I',
    npm error gyp info spawn args '/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/addon.gypi',
    npm error gyp info spawn args '-I',
    npm error gyp info spawn args '/nix/store/phh3xylzy3ljygrnm9s6c4b1dwwlgqrf-electron-unwrapped-38.7.1-headers/include/node/common.gypi',
    npm error gyp info spawn args '-Dlibrary=shared_library',
    npm error gyp info spawn args '-Dvisibility=default',
    npm error gyp info spawn args '-Dnode_root_dir=/nix/store/phh3xylzy3ljygrnm9s6c4b1dwwlgqrf-electron-unwrapped-38.7.1-headers',
    npm error gyp info spawn args '-Dnode_gyp_dir=/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp',
    npm error gyp info spawn args '-Dnode_lib_file=/nix/store/phh3xylzy3ljygrnm9s6c4b1dwwlgqrf-electron-unwrapped-38.7.1-headers/$(Configuration)/node.lib',
    npm error gyp info spawn args '-Dmodule_root_dir=/build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate',
    npm error gyp info spawn args '-Dnode_engine=v8',
    npm error gyp info spawn args '--depth=.',
    npm error gyp info spawn args '--no-parallel',
    npm error gyp info spawn args '--generator-output',
    npm error gyp info spawn args 'build',
    npm error gyp info spawn args '-Goutput_dir=.'
    npm error gyp info spawn args ]
    npm error gyp info spawn make
    npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
    npm error sed: can't read ./Release/.deps/Release/obj.target/validation/src/validation.o.d.raw: No such file or directory
    npm error rm: cannot remove './Release/.deps/Release/obj.target/validation/src/validation.o.d.raw': No such file or directory
    npm error make: *** [validation.target.mk:128: Release/obj.target/validation/src/validation.o] Error 1
    npm error gyp ERR! build error 
    npm error gyp ERR! stack Error: `make` failed with exit code: 2
    npm error gyp ERR! stack at ChildProcess.<anonymous> (/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/lib/build.js:219:23)
    npm error gyp ERR! System Linux 6.17.7
    npm error gyp ERR! command "/nix/store/hps7k16bd9isj7pfsjzg7q0wgvrw47kn-nodejs-22.21.1/bin/node" "/build/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
    npm error gyp ERR! cwd /build/source/node_modules/.pnpm/utf-8-validate@6.0.5/node_modules/utf-8-validate
    npm error gyp ERR! node -v v22.21.1
    npm error gyp ERR! node-gyp -v v11.5.0
    npm error gyp ERR! not ok
    npm error A complete log of this run can be found in: /build/tmp.vZCWnPsC7z/.npm/_logs/2025-12-17T22_35_00_186Z-debug-0.log
    
                    command=npm rebuild bufferutil@4.0.9 utf-8-validate@6.0.5 register-scheme@0.0.2
                    workingDir=

```
