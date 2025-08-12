From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app: 0.9.5 -> 0.10.3
Date: Tue, 12 Aug 2025 03:19:03 +0000
Message-ID: <432663.c3177557030@nixpkgs.nixlore.dev>
In-Reply-To: <432663@nixpkgs.nixlore.dev>
References: <432663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432663#issuecomment-3177557030
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to get `nixpkgs-review` to work properly (not sure if that's related) and I am unable to build `modrinth-app` on my machine, which is `aarch64-darwin`. Here's the build log:

Build log
Sorry about the ANSI escape codes, not sure if there was a better way to get this log than `nix log /nix/store/[...].drv | pbcopy`.
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qirl90qmhnb8qvmjp5irk4l9mdif8hcg-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qrf524sqb2sa1b94bqfk9nrdqfnkirq6-gradle-from-path.patch
patching file packages/app-lib/build.rs
applying patch /nix/store/hb20v5w1h9i44d741cwfw3arxyq1rbla-remove-spotless.patch
patching file packages/app-lib/java/build.gradle.kts
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/Cargo.lock and /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/modrinth-app-unwrapped-0.10.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.u3ff9ChaJ3 /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source
/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 38dd55a2b5d15928e6a54e1e7b0ac60b13a74bae
Valid from: Tue Aug 12 03:07:58 UTC 2025 until: Wed Aug 13 03:07:58 UTC 2025
Certificate fingerprints:
	 SHA1: 1A:3D:A3:D2:55:6E:4A:0C:55:81:DF:C8:80:54:AA:86:C0:24:4E:07
	 SHA256: B1:34:16:B4:8E:EC:D8:DD:B3:53:6D:B8:D7:A4:0E:CC:ED:94:B3:A7:8A:F1:0D:47:77:B4:77:8A:9B:9D:A4:0B
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: A4 A1 6C 4A 05 7B 77 35   92 0C EA 8D 76 F4 29 86  ..lJ..w5....v.).
0010: 84 E7 FC 94                                        ....
]
]

#2: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#3: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: A4 A1 6C 4A 05 7B 77 35   92 0C EA 8D 76 F4 29 86  ..lJ..w5....v.).
0010: 84 E7 FC 94                                        ....
]
]

Trust this certificate? [no]:  Certificate was added to keystore
Executing pnpmConfigHook
Using fetcherVersion: 1
Configuring pnpm store
/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0 /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source
/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source
Installing dependencies
Scope: all 16 workspace projects
Lockfile is up to date, resolution step is skipped
Progress: resolved 1, reused 0, downloaded 0, added 0
[1APackages: +1646[0K

Progress: resolved 1, reused 0, downloaded 0, added 0
[1AProgress: resolved 1646, reused 1, downloaded 0, added 0
[1AProgress: resolved 1646, reused 63, downloaded 0, added 0
[1AProgress: resolved 1646, reused 176, downloaded 0, added 0
[32C[1A373[35D[1B[32C[1A510[35D[1B[32C[1A729[35D[1B[32C[1A921[35D[1B[1AProgress: resolved 1646, reused 1107, downloaded 0, added 0
[33C[1A240[36D[1B[33C[1A454[36D[1B[33C[1A634, downloaded 0, added 4[59D[1B[1AProgress: resolved 1646, reused 1635, downloaded 0, added 41
[35C[1A6, downloaded 0, added 67[60D[1B[1AProgress: resolved 1646, reused 1636, downloaded 0, added 138
[59C[1A74[61D[1B[58C[1A255[61D[1B[58C[1A30[60D[1B[59C[1A58[61D[1B[59C[1A89[61D[1B[58C[1A455[61D[1B[58C[1A506[61D[1B[59C[1A54[61D[1B[58C[1A658[61D[1B[58C[1A745[61D[1B[59C[1A88[61D[1B[58C[1A81[60D[1B[59C[1A83[61D[1B[58C[1A945[61D[1B[1AProgress: resolved 1646, reused 1636, downloaded 0, added 1017
[60C[1A43[62D[1B[60C[1A78[62D[1B[59C[1A111[62D[1B[60C[1A46[62D[1B[60C[1A91[62D[1B[59C[1A252[62D[1B[59C[1A307[62D[1B[60C[1A48[62D[1B[60C[1A80[62D[1B[59C[1A468[62D[1B[59C[1A523[62D[1B[60C[1A97[62D[1B[59C[1A639[62D[1B[60C[1A41[62D[1B[61C[1A4[62D[1B[61C[1A5[62D[1B[61C[1A6[62D[1B[1AProgress: resolved 1646, reused 1636, downloaded 0, added 1646, done

devDependencies:
+ if-ci 3.0.0
+ prettier 3.3.2
+ turbo 2.5.4
+ vue 3.5.13

Done in 10.6s using pnpm v9.15.9
Patching scripts
patching script interpreter paths in node_modules/@eslint node_modules/@eslint-community node_modules/@nuxt node_modules/@nuxtjs node_modules/@stylistic node_modules/@types node_modules/@typescript-eslint node_modules/@vue node_modules/eslint node_modules/eslint-config-custom node_modules/eslint-config-flat-gitignore node_modules/eslint-config-prettier node_modules/eslint-config-standard node_modules/eslint-config-turbo node_modules/eslint-flat-config-utils node_modules/eslint-import-resolver-node node_modules/eslint-import-resolver-typescript node_modules/eslint-module-utils node_modules/eslint-plugin-es node_modules/eslint-plugin-import node_modules/eslint-plugin-import-x node_modules/eslint-plugin-jsdoc node_modules/eslint-plugin-n node_modules/eslint-plugin-node node_modules/eslint-plugin-prettier node_modules/eslint-plugin-promise node_modules/eslint-plugin-regexp node_modules/eslint-plugin-turbo node_modules/eslint-plugin-unicorn node_modules/eslint-plugin-vue node_modules/eslint-scope node_modules/eslint-utils node_modules/eslint-visitor-keys node_modules/if-ci node_modules/prettier node_modules/prettier-linter-helpers node_modules/prettier-plugin-tailwindcss node_modules/turbo node_modules/volar-service-prettier node_modules/vue node_modules/vue-eslint-parser node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm
node_modules/.bin/if-not-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.bin/turbo: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.bin/if-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/dist/cli/index.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/nft: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/listen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/openapi-typescript: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/listhen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nitropack@2.10.4_typescript@5.5.4_xml2js@0.6.2/node_modules/nitropack/node_modules/.bin/rollup-plugin-visualizer: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/giget@1.2.3/node_modules/giget/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/giget@1.2.3/node_modules/giget/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/giget@1.2.3/node_modules/giget/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/caniuse-api@3.0.0/node_modules/caniuse-api/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11/node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@mapbox+node-pre-gyp@1.0.11/node_modules/@mapbox/node-pre-gyp/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/resolve@1.22.8/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/semver@7.7.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/prettier@3.3.2/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@rollup+plugin-json@6.1.0_rollup@4.28.1/node_modules/@rollup/plugin-json/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-config-flat-gitignore@0.3.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-config-flat-gitignore/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@astrojs+mdx@4.1.0_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.7_fdproatmarh6rtmjbbekn62wpu/node_modules/@astrojs/mdx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+mdx@4.1.0_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.7_fdproatmarh6rtmjbbekn62wpu/node_modules/@astrojs/mdx/node_modules/.bin/astro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint@8.57.0/node_modules/eslint/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-config-prettier@9.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-config-prettier@9.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-config-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/svgo@3.3.2/node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/compress-commons@6.0.2/node_modules/compress-commons/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/estree-util-to-js@2.0.0/node_modules/estree-util-to-js/node_modules/.bin/astring: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxi@3.16.0/node_modules/nuxi/bin/nuxi.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/tsconfck@3.1.5_typescript@5.8.2/node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/tsconfck@3.1.5_typescript@5.8.2/node_modules/tsconfck/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tsconfck@3.1.5_typescript@5.8.2/node_modules/tsconfck/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-load-config@4.0.2_postcss@8.4.49/node_modules/postcss-load-config/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-hot-client@0.2.3_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_/node_modules/vite-hot-client/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/openapi-typescript@7.4.4_typescript@5.5.4/node_modules/openapi-typescript/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/openapi-typescript@7.4.4_typescript@5.5.4/node_modules/openapi-typescript/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/openapi-typescript@7.4.4_typescript@5.5.4/node_modules/openapi-typescript/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/semver@6.3.1/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/giget@2.0.0/node_modules/giget/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/giget@2.0.0/node_modules/giget/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint@9.13.0_jiti@2.4.2/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint@9.13.0_jiti@2.4.2/node_modules/eslint/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/which@1.3.1/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/out/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vercel+nft@0.27.7_rollup@4.28.1/node_modules/@vercel/nft/node_modules/.bin/node-pre-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/autoprefixer: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+vite-builder@3.14.1592_@types+node@20.14.11_eslint@8.57.0_magicast@0.3.5_optionator@0.9_etfxds7evl3dyx4ipld2yucbsq/node_modules/@nuxt/vite-builder/node_modules/.bin/rollup-plugin-visualizer: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/regexp-tree@0.1.27/node_modules/regexp-tree/bin/regexp-tree: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-import-resolver-node@0.3.9/node_modules/eslint-import-resolver-node/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unimport@3.14.4_rollup@4.28.1/node_modules/unimport/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@8.10.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/sitemap@8.0.0/node_modules/sitemap/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/regjsparser@0.10.0/node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/regjsparser@0.10.0/node_modules/regjsparser/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@4.5.3_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@4.5.3_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@4.5.3_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@4.5.3_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@4.5.3_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/esbuild@0.24.0/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild@0.24.0/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+telemetry@3.2.0/node_modules/@astrojs/telemetry/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-vue-inspector@5.1.3_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_/node_modules/vite-plugin-vue-inspector/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/mime@3.0.0/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/unenv@1.10.0/node_modules/unenv/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-alias@5.1.1_rollup@4.28.1/node_modules/@rollup/plugin-alias/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+helper-create-class-features-plugin@7.25.9_@babel+core@7.26.0/node_modules/@babel/helper-create-class-features-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/turbo@2.5.4/node_modules/turbo/bin/turbo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-utils@3.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-prettier@5.2.1_@types+eslint@9.6.1_eslint-config-prettier@9.1.0_eslint@9.13.0_j_ezxf54d2liulkg52244ut7oudq/node_modules/eslint-plugin-prettier/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-prettier@5.2.1_@types+eslint@9.6.1_eslint-config-prettier@9.1.0_eslint@9.13.0_j_ezxf54d2liulkg52244ut7oudq/node_modules/eslint-plugin-prettier/node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-prettier@5.2.1_@types+eslint@9.6.1_eslint-config-prettier@9.1.0_eslint@9.13.0_j_ezxf54d2liulkg52244ut7oudq/node_modules/eslint-plugin-prettier/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cssnano-preset-default@7.0.6_postcss@8.4.49/node_modules/cssnano-preset-default/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/archiver-utils@5.0.2/node_modules/archiver-utils/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/yaml@2.6.1/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+utils@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/zod-to-ts@1.2.0_typescript@5.8.2_zod@3.24.2/node_modules/zod-to-ts/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/zod-to-ts@1.2.0_typescript@5.8.2_zod@3.24.2/node_modules/zod-to-ts/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn@8.15.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@nuxt+schema@3.14.1592_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/schema/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint+compat@1.2.1_eslint@9.13.0_jiti@2.4.2_/node_modules/@eslint/compat/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cronstrue@2.52.0/node_modules/cronstrue/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-vue@9.29.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-vue/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-vue@9.29.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-vue/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.29.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typesc_kss34evaskgmcgf4ik5yqjw5na/node_modules/eslint-plugin-import/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.29.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typesc_kss34evaskgmcgf4ik5yqjw5na/node_modules/eslint-plugin-import/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/c12@3.0.4_magicast@0.3.5/node_modules/c12/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/c12@3.0.4_magicast@0.3.5/node_modules/c12/node_modules/.bin/giget: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+cli-lib@6.4.2_@vue+compiler-core@3.5.13_vue@3.5.13_typescript@5.5.4_/node_modules/@formatjs/cli-lib/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+cli-lib@6.4.2_@vue+compiler-core@3.5.13_vue@3.5.13_typescript@5.5.4_/node_modules/@formatjs/cli-lib/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+language-server@2.15.4_prettier@3.3.2_typescript@5.8.2/node_modules/@astrojs/language-server/bin/nodeServer.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@astrojs+language-server@2.15.4_prettier@3.3.2_typescript@5.8.2/node_modules/@astrojs/language-server/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-docker@2.2.1/node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@redocly+openapi-core@1.25.15_supports-color@9.4.0/node_modules/@redocly/openapi-core/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+compiler-sfc@3.5.13/node_modules/@vue/compiler-sfc/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cssesc@3.0.0/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nopt@5.0.0/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/yaml@2.8.0/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/make-dir@3.1.0/node_modules/make-dir/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-svg-loader@5.1.0_vue@3.5.13_typescript@5.5.4_/node_modules/vite-svg-loader/node_modules/.bin/svgo: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+yaml2ts@0.2.2/node_modules/@astrojs/yaml2ts/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/which@3.0.1/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss-selector-parser@6.1.2/node_modules/postcss-selector-parser/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/sucrase@3.35.0/node_modules/sucrase/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/flat-cache@3.2.0/node_modules/flat-cache/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro-expressive-code@0.40.2_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34._qbg4vifkogg3vbovmqsfc7ejtm/node_modules/astro-expressive-code/node_modules/.bin/astro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+markdown-remark@6.2.0/node_modules/@astrojs/markdown-remark/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@2.0.0_@vue+compiler-core@3.5.13_rollup@4.28.1_vite@5.4.11_@types+node@20.14.1_orv7yph6x6glgabn5fr32j2ofe/node_modules/@vintl/unplugin/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@2.0.0_@vue+compiler-core@3.5.13_rollup@4.28.1_vite@5.4.11_@types+node@20.14.1_orv7yph6x6glgabn5fr32j2ofe/node_modules/@vintl/unplugin/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@2.0.0_@vue+compiler-core@3.5.13_rollup@4.28.1_vite@5.4.11_@types+node@20.14.1_orv7yph6x6glgabn5fr32j2ofe/node_modules/@vintl/unplugin/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@2.0.0_@vue+compiler-core@3.5.13_rollup@4.28.1_vite@5.4.11_@types+node@20.14.1_orv7yph6x6glgabn5fr32j2ofe/node_modules/@vintl/unplugin/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-import-resolver-typescript@3.6.1_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2_e27r5yvfkmuki4c3sm27i5w3m4/node_modules/eslint-import-resolver-typescript/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/rollup@4.34.9/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/astring@1.8.6/node_modules/astring/bin/astring: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nypm@0.4.1/node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/tsconfig-paths@3.15.0/node_modules/tsconfig-paths/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+intl@2.10.4_typescript@5.5.4/node_modules/@formatjs/intl/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+intl@2.10.4_typescript@5.5.4/node_modules/@formatjs/intl/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cross-spawn@6.0.6/node_modules/cross-spawn/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cross-spawn@6.0.6/node_modules/cross-spawn/node_modules/.bin/which: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-svgo@7.0.1_postcss@8.4.49/node_modules/postcss-svgo/node_modules/.bin/svgo: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/html-minifier-terser@7.2.0/node_modules/html-minifier-terser/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/html-minifier-terser@7.2.0/node_modules/html-minifier-terser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vueuse+core@9.13.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/core/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+core@9.13.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/core/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.14.0/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-tsc@2.1.6_typescript@5.5.4/node_modules/vue-tsc/bin/vue-tsc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vue-tsc@2.1.6_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-tsc@2.1.6_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-tsc@2.1.6_typescript@5.5.4/node_modules/vue-tsc/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/xss@1.0.15/node_modules/xss/bin/xss: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esprima@4.0.1/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/untyped@1.5.1/node_modules/untyped/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/untyped@1.5.1/node_modules/untyped/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/untyped@1.5.1/node_modules/untyped/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/prettier@2.8.7/node_modules/prettier/bin-prettier.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vue+devtools-core@7.6.4_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0__vue@3.5.13_typescript@5.5.4_/node_modules/@vue/devtools-core/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/sass@1.77.6/node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/gauge@3.0.2/node_modules/gauge/node_modules/.bin/color-support: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vitefu@1.0.6_vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0_/node_modules/vitefu/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@2.1.4/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+eslint-config@0.5.7_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@nuxt/eslint-config/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-replace@6.0.1_rollup@4.28.1/node_modules/@rollup/plugin-replace/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/esbuild@0.18.20/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild@0.18.20/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nuxt-telemetry: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-inside-container: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nuxi-ng: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nitropack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/devtools-wizard: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/autoprefixer: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nft: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/astro-ls: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/yaml-language-server: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tauri: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/pagefind: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/astro-check: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/xss: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/listen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/sitemap: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/giget: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/astring: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tailwind: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/svgo: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/regjsparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/untun: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/devtools: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/markdown-it: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/formatjs: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vue-tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nuxt-cli: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nuxi: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/cronstrue: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nuxt: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/vite-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/direction: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/openapi-typescript: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/astro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/regexp-tree: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tsconfck: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/tailwindcss: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/html-minifier-terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/color-support: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nitro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/ansi-to-html: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/listhen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/node-pre-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/rollup-plugin-visualizer: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node_modules/.bin/nopt: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/autoprefixer@10.4.20_postcss@8.4.49/node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/autoprefixer@10.4.20_postcss@8.4.49/node_modules/autoprefixer/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/semver@7.6.3/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-import-x@4.3.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/eslint-plugin-import-x/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-import-x@4.3.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/eslint-plugin-import-x/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+generator@7.26.3/node_modules/@babel/generator/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+generator@7.26.3/node_modules/@babel/generator/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools-wizard@1.6.3/node_modules/@nuxt/devtools-wizard/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools-wizard@1.6.3/node_modules/@nuxt/devtools-wizard/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/prettier-plugin-tailwindcss@0.6.5_prettier@3.3.2/node_modules/prettier-plugin-tailwindcss/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/json5@2.2.3/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@nuxt+telemetry@2.6.0_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/telemetry/bin/nuxt-telemetry.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@nuxt+telemetry@2.6.0_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/telemetry/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+telemetry@2.6.0_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/telemetry/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+telemetry@2.6.0_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/telemetry/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn-import-attributes@1.9.5_acorn@8.14.0/node_modules/acorn-import-attributes/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nanoid@3.3.11/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@tauri-apps+cli@2.5.0/node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vueuse+shared@11.1.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/shared/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+shared@11.1.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/shared/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+starlight@0.32.2_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_s_c5jmghlssqft772e6itpendtvy/node_modules/@astrojs/starlight/node_modules/.bin/pagefind: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+starlight@0.32.2_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_s_c5jmghlssqft772e6itpendtvy/node_modules/@astrojs/starlight/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+starlight@0.32.2_astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_s_c5jmghlssqft772e6itpendtvy/node_modules/@astrojs/starlight/node_modules/.bin/astro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/typescript-auto-import-cache@0.3.3/node_modules/typescript-auto-import-cache/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/webpack@5.92.1/node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/webpack@5.92.1/node_modules/webpack/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/webpack@5.92.1/node_modules/webpack/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/terser-webpack-plugin@5.3.14_webpack@5.92.1/node_modules/terser-webpack-plugin/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/terser-webpack-plugin@5.3.14_webpack@5.92.1/node_modules/terser-webpack-plugin/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@5.1.4_rollup@4.34.9/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unplugin@1.16.0/node_modules/unplugin/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/pagefind@1.3.0/node_modules/pagefind/lib/runner/bin.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vintl+nuxt@1.9.2_@vue+compiler-core@3.5.13_magicast@0.3.5_rollup@4.28.1_typescript@5.5.4_vit_2g2e2twekewpggwaoyd2beofwi/node_modules/@vintl/nuxt/node_modules/.bin/astring: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-module-utils@2.8.1_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typescri_py4uahbvbqn4byxupppeqaw2ey/node_modules/eslint-module-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/volar-service-yaml@0.0.62_@volar+language-service@2.4.11/node_modules/volar-service-yaml/node_modules/.bin/yaml-language-server: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+utils@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-inject@5.0.5_rollup@4.28.1/node_modules/@rollup/plugin-inject/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@cloudflare+kv-asset-handler@0.3.4/node_modules/@cloudflare/kv-asset-handler/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/sharp@0.33.5/node_modules/sharp/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+traverse@7.26.4/node_modules/@babel/traverse/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-es@4.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-es/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.21.0_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2_j4hvutjejmnkkqtmzpsfwsnipq/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.21.0_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2_j4hvutjejmnkkqtmzpsfwsnipq/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.21.0_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2_j4hvutjejmnkkqtmzpsfwsnipq/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@6.21.0_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2_j4hvutjejmnkkqtmzpsfwsnipq/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/he@1.2.0/node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@volar+kit@2.4.11_typescript@5.8.2/node_modules/@volar/kit/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@volar+kit@2.4.11_typescript@5.8.2/node_modules/@volar/kit/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/js-yaml@3.14.1/node_modules/js-yaml/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/espree@9.6.1/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/node_modules/.bin/tsconfck: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/astro@5.4.1_@types+node@22.4.1_db0@0.3.2_jiti@2.4.2_rollup@4.34.9_sass@1.77.6_terser@5.42.0_typescript@5.8.2_yaml@2.8.0/node_modules/astro/astro.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/safe-regex@2.1.1/node_modules/safe-regex/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/safe-regex@2.1.1/node_modules/safe-regex/node_modules/.bin/regexp-tree: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/ast-kit@1.3.2/node_modules/ast-kit/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+sitemap@3.2.1/node_modules/@astrojs/sitemap/node_modules/.bin/sitemap: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-colormin@7.0.2_postcss@8.4.49/node_modules/postcss-colormin/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue@3.5.13_typescript@5.5.4/node_modules/vue/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue@3.5.13_typescript@5.5.4/node_modules/vue/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@volar+language-server@2.4.11/node_modules/@volar/language-server/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-reduce-initial@7.0.2_postcss@8.4.49/node_modules/postcss-reduce-initial/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/mime@4.0.4/node_modules/mime/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/mime@4.0.4/node_modules/mime/src/mime_cli.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nanoid@3.3.7/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vitejs+plugin-vue@5.2.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0__vue@3.5.13_typescript@5.5.4_/node_modules/@vitejs/plugin-vue/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.21.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.21.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@6.21.0_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@4.28.1/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-node-resolve@15.3.0_rollup@4.28.1/node_modules/@rollup/plugin-node-resolve/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unctx@2.3.1/node_modules/unctx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/crc32-stream@6.0.0/node_modules/crc32-stream/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vitejs+plugin-vue-jsx@4.1.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0__vue@3.5.13_typescript@5.5.4_/node_modules/@vitejs/plugin-vue-jsx/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/untyped@2.0.0/node_modules/untyped/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/untyped@2.0.0/node_modules/untyped/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/markdown-it@13.0.2/node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@nuxt+kit@3.14.1592_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/kit/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+kit@3.14.1592_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/kit/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+kit@3.14.1592_magicast@0.3.5_rollup@4.28.1/node_modules/@nuxt/kit/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.1.3_browserslist@4.25.0/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.1.3_browserslist@4.25.0/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/jsesc@0.5.0/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/hast-util-select@6.0.2/node_modules/hast-util-select/node_modules/.bin/direction: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.26.0/node_modules/@babel/core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.26.0/node_modules/@babel/core/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+core@7.26.0/node_modules/@babel/core/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/detect-libc@1.0.3/node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/semver@7.7.2/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/gray-matter@4.0.3/node_modules/gray-matter/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-config-standard@17.1.0_eslint-plugin-import@2.29.1_@typescript-eslint+parser@6.21.0_es_3rktimywf2ya55cpdj6s657lwa/node_modules/eslint-config-standard/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/ast-walker-scope@0.6.2/node_modules/ast-walker-scope/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/semver@5.7.2/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/builtins@5.1.0/node_modules/builtins/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-config-turbo@2.0.7_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-config-turbo/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/clear@0.1.0/node_modules/clear/examples/delay-clear.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/clear@0.1.0/node_modules/clear/examples/clear.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/clear@0.1.0/node_modules/clear/examples/full-clear-false.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.16.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2_kwrisb3iuelrguvppcoepyrnsm/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.16.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2_kwrisb3iuelrguvppcoepyrnsm/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@7.16.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2_kwrisb3iuelrguvppcoepyrnsm/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/espree@10.2.0/node_modules/espree/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@4.28.1/node_modules/@rollup/plugin-terser/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-terser@0.4.4_rollup@4.28.1/node_modules/@rollup/plugin-terser/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/esast-util-from-js@2.0.1/node_modules/esast-util-from-js/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/browserslist@4.24.2/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/browserslist@4.24.2/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@babel+parser@7.26.3/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nanoid@3.3.8/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/acorn-jsx@5.3.2_acorn@8.15.0/node_modules/acorn-jsx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxtjs+eslint-config-typescript@12.1.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@nuxtjs/eslint-config-typescript/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+shared@9.13.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/shared/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+shared@9.13.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/shared/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@1.5.2_@vue+compiler-core@3.5.13_rollup@3.29.4_vite@4.5.3_@types+node@22.4.1_s_otvqx3ixx7bujja56kbgmge3ay/node_modules/@vintl/unplugin/node_modules/.bin/webpack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@1.5.2_@vue+compiler-core@3.5.13_rollup@3.29.4_vite@4.5.3_@types+node@22.4.1_s_otvqx3ixx7bujja56kbgmge3ay/node_modules/@vintl/unplugin/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@1.5.2_@vue+compiler-core@3.5.13_rollup@3.29.4_vite@4.5.3_@types+node@22.4.1_s_otvqx3ixx7bujja56kbgmge3ay/node_modules/@vintl/unplugin/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vintl+unplugin@1.5.2_@vue+compiler-core@3.5.13_rollup@3.29.4_vite@4.5.3_@types+node@22.4.1_s_otvqx3ixx7bujja56kbgmge3ay/node_modules/@vintl/unplugin/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-node@2.1.8_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite-node/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-node@2.1.8_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss-minify-params@7.0.2_postcss@8.4.49/node_modules/postcss-minify-params/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@6.2.0_@types+node@22.4.1_jiti@2.4.2_sass@1.77.6_terser@5.42.0_yaml@2.8.0/node_modules/vite/node_modules/.bin/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/node-gyp-build@4.8.1/node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.1/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/node-gyp-build@4.8.1/node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-wsl@3.1.0/node_modules/is-wsl/node_modules/.bin/is-inside-container: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn-import-attributes@1.9.5_acorn@8.15.0/node_modules/acorn-import-attributes/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/yaml-language-server@1.15.0/node_modules/yaml-language-server/bin/yaml-language-server: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/yaml-language-server@1.15.0/node_modules/yaml-language-server/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/yaml-language-server@1.15.0/node_modules/yaml-language-server/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/jiti@2.4.2/node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-node@11.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-node/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-node@11.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-node/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-node@11.1.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-node/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+plugin-commonjs@28.0.1_rollup@4.28.1/node_modules/@rollup/plugin-commonjs/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.29.1_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typesc_ivafksogslv32irqm5rzpveq6q/node_modules/eslint-plugin-import/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-import@2.29.1_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__typesc_ivafksogslv32irqm5rzpveq6q/node_modules/eslint-plugin-import/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/ansi-to-html@0.7.2/node_modules/ansi-to-html/bin/ansi-to-html: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@formatjs+ts-transformer@3.13.14/node_modules/@formatjs/ts-transformer/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+ts-transformer@3.13.14/node_modules/@formatjs/ts-transformer/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+template@7.25.9/node_modules/@babel/template/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/typescript@5.8.2/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.8.2/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/node-addon-api@7.1.0/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vscode-languageclient@7.0.0/node_modules/vscode-languageclient/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vscode-languageclient@7.0.0/node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/bash"
node_modules/.pnpm/@vue+eslint-config-typescript@13.0.0_eslint-plugin-vue@9.29.0_eslint@9.13.0_jiti@2.4.2___esli_nl7cpvavwtod6v3mjxya7cldmq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+eslint-config-typescript@13.0.0_eslint-plugin-vue@9.29.0_eslint@9.13.0_jiti@2.4.2___esli_nl7cpvavwtod6v3mjxya7cldmq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+eslint-config-typescript@13.0.0_eslint-plugin-vue@9.29.0_eslint@9.13.0_jiti@2.4.2___esli_nl7cpvavwtod6v3mjxya7cldmq/node_modules/@vue/eslint-config-typescript/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-docker@3.0.0/node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-promise@6.4.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-promise/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tar@6.2.1/node_modules/tar/node_modules/.bin/mkdirp: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/mime@1.6.0/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/mime@1.6.0/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vscode-languageserver@9.0.1/node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss-import@15.1.0_postcss@8.4.49/node_modules/postcss-import/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@formatjs+cli@6.2.12_@vue+compiler-core@3.5.13_vue@3.5.13_typescript@5.5.4_/node_modules/@formatjs/cli/bin/formatjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/unimport@5.1.0/node_modules/unimport/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@54.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@54.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@54.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/regjsparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@54.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@54.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/regexp-tree: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unstorage@1.13.1_ioredis@5.4.1/node_modules/unstorage/node_modules/.bin/listen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unstorage@1.13.1_ioredis@5.4.1/node_modules/unstorage/node_modules/.bin/listhen: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/jiti@1.21.6/node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.10.0_@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2_tvjya6nv4xkhphocnhn5rcoylu/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.10.0_@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2_tvjya6nv4xkhphocnhn5rcoylu/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.10.0_@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2_tvjya6nv4xkhphocnhn5rcoylu/node_modules/@typescript-eslint/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unplugin@2.0.0-beta.1/node_modules/unplugin/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/stylehacks@7.0.4_postcss@8.4.49/node_modules/stylehacks/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/normalize-package-data@2.5.0/node_modules/normalize-package-data/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/normalize-package-data@2.5.0/node_modules/normalize-package-data/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/c12@2.0.1_magicast@0.3.5/node_modules/c12/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/c12@2.0.1_magicast@0.3.5/node_modules/c12/node_modules/.bin/giget: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@stylistic+eslint-plugin@2.9.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@stylistic/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/glob@10.4.2/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.8.3/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-unicorn@44.0.2_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@44.0.2_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@44.0.2_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/regexp-tree: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unplugin@2.3.5/node_modules/unplugin/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.0_eslint@8.57.0/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/load-yaml-file@0.2.0/node_modules/load-yaml-file/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/core-js-compat@3.37.1/node_modules/core-js-compat/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+core@11.1.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/core/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vueuse+core@11.1.0_vue@3.5.13_typescript@5.5.4_/node_modules/@vueuse/core/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-eslint-parser@9.4.3_eslint@9.13.0_jiti@2.4.2_/node_modules/vue-eslint-parser/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-eslint-parser@9.4.3_eslint@9.13.0_jiti@2.4.2_/node_modules/vue-eslint-parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools-kit@1.6.3_magicast@0.3.5_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_/node_modules/@nuxt/devtools-kit/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/open@10.1.0/node_modules/open/node_modules/.bin/is-inside-container: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/open@10.1.0/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vitejs+plugin-vue@5.2.1_vite@5.4.11_@types+node@22.4.1_sass@1.77.6_terser@5.42.0__vue@3.5.13_typescript@5.5.4_/node_modules/@vitejs/plugin-vue/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-turbo@2.0.7_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-turbo/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/color-support@1.1.3/node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+type-utils@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+type-utils@6.21.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/type-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/open@8.4.2/node_modules/open/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/open@8.4.2/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/which@2.0.2/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@nuxt+kit@3.17.5_magicast@0.3.5/node_modules/@nuxt/kit/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+kit@3.17.5_magicast@0.3.5/node_modules/@nuxt/kit/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+kit@3.17.5_magicast@0.3.5/node_modules/@nuxt/kit/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/devtools-wizard: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/node_modules/.bin/cronstrue: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+devtools@1.6.3_rollup@4.28.1_vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0_rgys5m7ntqvjfbc6tc3rwziiei/node_modules/@nuxt/devtools/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@eslint-community+eslint-utils@4.4.0_eslint@9.13.0_jiti@2.4.2_/node_modules/@eslint-community/eslint-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/volar-service-typescript@0.0.62_@volar+language-service@2.4.11/node_modules/volar-service-typescript/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/rollup@3.29.4/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-module-utils@2.8.1_@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typescri_pghh6u23n5sgvndofr67bbq22q/node_modules/eslint-module-utils/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.2/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/update-browserslist-db@1.1.1_browserslist@4.24.2/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-turbo@2.5.4_eslint@9.13.0_jiti@2.4.2__turbo@2.5.4/node_modules/eslint-plugin-turbo/node_modules/.bin/turbo: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-turbo@2.5.4_eslint@9.13.0_jiti@2.4.2__turbo@2.5.4/node_modules/eslint-plugin-turbo/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/bin/nuxt.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nuxt-telemetry: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nuxi-ng: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nitropack: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nypm: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/devtools: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/untyped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nuxt-cli: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nuxi: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nuxt: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nuxt@3.14.1592_@parcel+watcher@2.4.1_@types+node@20.14.11_eslint@8.57.0_ioredis@5.4.1_magicas_jzcryah4zdlrlog4sgtlblerfu/node_modules/nuxt/node_modules/.bin/nitro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+check@0.9.4_prettier@3.3.2_typescript@5.8.2/node_modules/@astrojs/check/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+check@0.9.4_prettier@3.3.2_typescript@5.8.2/node_modules/@astrojs/check/node_modules/.bin/astro-ls: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@astrojs+check@0.9.4_prettier@3.3.2_typescript@5.8.2/node_modules/@astrojs/check/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/volar-service-prettier@0.0.62_@volar+language-service@2.4.11_prettier@3.3.2/node_modules/volar-service-prettier/node_modules/.bin/prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/browserslist@4.25.0/node_modules/browserslist/node_modules/.bin/update-browserslist-db: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/browserslist@4.25.0/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/if-ci@3.0.0/node_modules/if-ci/bin/if-ci.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/if-ci@3.0.0/node_modules/if-ci/bin/if-not-ci.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/if-ci@3.0.0/node_modules/if-ci/node_modules/.bin/is-ci: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-jsdoc@50.4.3_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-jsdoc/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-jsdoc@50.4.3_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-jsdoc/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nypm@0.6.0/node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vue@3.5.13_typescript@5.8.3/node_modules/vue/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue@3.5.13_typescript@5.8.3/node_modules/vue/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@eslint+eslintrc@3.1.0/node_modules/@eslint/eslintrc/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+language-core@2.1.6_typescript@5.5.4/node_modules/@vue/language-core/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+language-core@2.1.6_typescript@5.5.4/node_modules/@vue/language-core/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unctx@2.4.1/node_modules/unctx/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/micromark-extension-mdxjs@3.0.0/node_modules/micromark-extension-mdxjs/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-inside-container@1.0.0/node_modules/is-inside-container/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@rollup+pluginutils@5.1.3_rollup@3.29.4/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-inspect@0.8.9_@nuxt+kit@3.14.1592_magicast@0.3.5_rollup@4.28.1__rollup@4.28.1_vit_r4yf4wrk5kv2dtgcrvq2a52q4i/node_modules/vite-plugin-inspect/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/terser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite@5.4.11_@types+node@20.14.11_sass@1.77.6_terser@5.42.0/node_modules/vite/node_modules/.bin/sass: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-convert-values@7.0.4_postcss@8.4.49/node_modules/postcss-convert-values/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/installServerIntoExtension: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/vite: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/vue-tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vite-plugin-checker@0.8.0_eslint@8.57.0_optionator@0.9.4_typescript@5.5.4_vite@5.4.11_@types+_5mkvvicfbe76ckla5sftv526iu/node_modules/vite-plugin-checker/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-regexp@2.6.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-regexp/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/rollup-plugin-visualizer@5.12.0_rollup@4.28.1/node_modules/rollup-plugin-visualizer/dist/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/rollup-plugin-visualizer@5.12.0_rollup@4.28.1/node_modules/rollup-plugin-visualizer/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@readme+json-schema-ref-parser@1.2.0/node_modules/@readme/json-schema-ref-parser/node_modules/.bin/js-yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss@8.4.49/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/esbuild@0.25.0/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/esbuild@0.25.0/node_modules/esbuild/node_modules/.bin/esbuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@7.16.1_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/direction@2.0.1/node_modules/direction/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/eslint-plugin-n@15.7.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-n/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-n@15.7.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-n/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-n@15.7.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-n/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/untun@0.1.3/node_modules/untun/bin/untun.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/jsesc@3.0.2/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@parcel+watcher@2.4.1/node_modules/@parcel/watcher/node_modules/.bin/detect-libc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxt+eslint-plugin@0.5.7_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@nuxt/eslint-plugin/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/cross-spawn@7.0.3/node_modules/cross-spawn/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.13_typescript@5.5.4_/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.13_typescript@5.5.4_/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.13_typescript@5.5.4_/node_modules/vue-demi/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.13_typescript@5.5.4_/node_modules/vue-demi/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.16.1_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.16.1_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+typescript-estree@7.16.1_typescript@5.5.4/node_modules/@typescript-eslint/typescript-estree/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/magicast@0.3.5/node_modules/magicast/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@nuxtjs+eslint-config@12.0.0_@typescript-eslint+parser@6.21.0_eslint@9.13.0_jiti@2.4.2__types_uj2pnt7odaiywsgscsmygrqcie/node_modules/@nuxtjs/eslint-config/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/starlight-openapi@0.14.0_@astrojs+markdown-remark@6.2.0_@astrojs+starlight@0.32.2_astro@5.4.1_3l72yp4wpb5wmbjatr4evzhftu/node_modules/starlight-openapi/node_modules/.bin/astro: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@rollup+pluginutils@5.1.3_rollup@4.28.1/node_modules/@rollup/pluginutils/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-wsl@2.2.0/node_modules/is-wsl/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.25.9/node_modules/@babel/helper-compilation-targets/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@babel+helper-compilation-targets@7.25.9/node_modules/@babel/helper-compilation-targets/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-merge-rules@7.0.4_postcss@8.4.49/node_modules/postcss-merge-rules/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+babel-plugin-resolve-type@1.2.5_@babel+core@7.26.0/node_modules/@vue/babel-plugin-resolve-type/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@55.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/jsesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@55.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/semver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@55.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/regjsparser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@55.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-unicorn@55.0.0_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-unicorn/node_modules/.bin/regexp-tree: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss@8.5.3/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/json5@1.0.2/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/postcss-minify-selectors@7.0.4_postcss@8.4.49/node_modules/postcss-minify-selectors/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unplugin-vue-router@0.10.9_rollup@4.28.1_vue-router@4.5.0_vue@3.5.13_typescript@5.5.4___vue@3.5.13_typescript@5.5.4_/node_modules/unplugin-vue-router/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/unplugin-vue-router@0.10.9_rollup@4.28.1_vue-router@4.5.0_vue@3.5.13_typescript@5.5.4___vue@3.5.13_typescript@5.5.4_/node_modules/unplugin-vue-router/node_modules/.bin/yaml: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/is-ci@2.0.0/node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@typescript-eslint+parser@8.10.0_eslint@9.13.0_jiti@2.4.2__typescript@5.5.4/node_modules/@typescript-eslint/parser/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/nanoid@5.0.7/node_modules/nanoid/bin/nanoid.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/nypm@0.3.12/node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.5.4/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/typescript@5.5.4/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/@vue+compiler-vue2@2.7.16/node_modules/@vue/compiler-vue2/node_modules/.bin/he: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/rollup@4.28.1/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/send@0.19.0/node_modules/send/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/mlly@1.7.4/node_modules/mlly/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/crc-32@1.2.2/node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/listhen@1.9.0/node_modules/listhen/bin/listhen.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/listhen@1.9.0/node_modules/listhen/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/listhen@1.9.0/node_modules/listhen/node_modules/.bin/untun: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/pinia@2.1.7_typescript@5.5.4_vue@3.5.13_typescript@5.5.4_/node_modules/pinia/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/pinia@2.1.7_typescript@5.5.4_vue@3.5.13_typescript@5.5.4_/node_modules/pinia/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/pinia@2.1.7_typescript@5.5.4_vue@3.5.13_typescript@5.5.4_/node_modules/pinia/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/pinia@2.1.7_typescript@5.5.4_vue@3.5.13_typescript@5.5.4_/node_modules/pinia/node_modules/.bin/vue-demi-fix: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/@vue+compiler-core@3.5.13/node_modules/@vue/compiler-core/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.4/node_modules/tailwindcss/node_modules/.bin/jiti: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.4/node_modules/tailwindcss/node_modules/.bin/sucrase: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.4/node_modules/tailwindcss/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.4/node_modules/tailwindcss/node_modules/.bin/sucrase-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/tailwindcss@3.4.4/node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/mlly@1.7.3/node_modules/mlly/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss-normalize-unicode@7.0.2_postcss@8.4.49/node_modules/postcss-normalize-unicode/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/eslint-plugin-es@3.0.1_eslint@9.13.0_jiti@2.4.2_/node_modules/eslint-plugin-es/node_modules/.bin/eslint: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/acorn@8.14.0/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/markdown-it@14.1.0/node_modules/markdown-it/bin/markdown-it.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/terser@5.42.0/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/terser@5.42.0/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node"
node_modules/.pnpm/terser@5.42.0/node_modules/terser/node_modules/.bin/acorn: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/postcss@8.5.5/node_modules/postcss/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/ts-api-utils@1.3.0_typescript@5.5.4/node_modules/ts-api-utils/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
node_modules/.pnpm/ts-api-utils@1.3.0_typescript@5.5.4/node_modules/ts-api-utils/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh"
Finished pnpmConfigHook
configurePhase completed in 57 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing tauriBuildHook
cargo-tauri.hook cargoFlags: -j 8 --target aarch64-apple-darwin --offline --profile release
cargo-tauri.hook tauriFlags: --bundles app --target aarch64-apple-darwin
        Info `tauri-build` dependency has workspace inheritance enabled. The features array won't be automatically rewritten. Expected features: []
        Info `tauri` dependency has workspace inheritance enabled. The features array won't be automatically rewritten. Expected features: [protocol-asset, macos-private-api]
     Running beforeBuildCommand `pnpm turbo run build --filter=@modrinth/app-frontend`
        Warn sw_vers command failed with Os { code: 2, kind: NotFound, message: "No such file or directory" }
turbo 2.5.5

[2m• Packages in scope: @modrinth/app-frontend[0m
[2m• Running [0m[1m[2mbuild[0m[2m in 1 packages
[0m[2m• Remote caching disabled[0m
[35m@modrinth/app-frontend:build: [0mcache miss, executing [2md8c40b166a397e82[0m
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m> @modrinth/app-frontend@0.10.3 build /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/apps/app-frontend
[35m@modrinth/app-frontend:build: [0m> vue-tsc --noEmit && vite build
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0mvite v5.4.11 building for production...
[35m@modrinth/app-frontend:build: [0mtransforming...
[35m@modrinth/app-frontend:build: [0mBrowserslist: browsers data (caniuse-lite) is 9 months old. Please run:
[35m@modrinth/app-frontend:build: [0m  npx update-browserslist-db@latest
[35m@modrinth/app-frontend:build: [0m  Why you should do it regularly: https://github.com/browserslist/update-db#readme
[35m@modrinth/app-frontend:build: [0m✓ 1222 modules transformed.
[35m@modrinth/app-frontend:build: [0mwarnings when minifying css:
[35m@modrinth/app-frontend:build: [0m▲ [WARNING] Expected identifier but found "-" [css-syntax-error]
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m    <stdin>:1960:2:
[35m@modrinth/app-frontend:build: [0m      1960 │   -: |\s;
[35m@modrinth/app-frontend:build: [0m           ╵   ^
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m▲ [WARNING] Expected identifier but found "-" [css-syntax-error]
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m    <stdin>:1963:2:
[35m@modrinth/app-frontend:build: [0m      1963 │   -: |;
[35m@modrinth/app-frontend:build: [0m           ╵   ^
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0mrendering chunks...
[35m@modrinth/app-frontend:build: [0mcomputing gzip size...
[35m@modrinth/app-frontend:build: [0mdist/index.html                                 0.48 kB │ gzip:   0.31 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/cape-BhmkDg0d.gltf                  4.87 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/classic-player-Cs01H8Sn.gltf      131.78 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/slim-player-HpDD_uqI.gltf         131.80 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/sad-modrinth-bot-Cn2CJGM8.webp    167.29 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/sobbing-CK4IeFhu.webp             196.64 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/angry-CWyFORv8.webp               224.59 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/sad-BGjbvhhA.webp                 239.86 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/annoyed-Bni5XFFY.webp             243.25 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/waving-CKHTpVuI.webp              246.36 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/thinking-C_5m7uSO.webp            252.76 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/cube-FjxyQgGa.png                 276.32 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/excited-FZUJFiuv.webp             282.76 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/laughing-BVf38WYU.webp            296.73 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/confused-C_k7W8WY.webp            354.91 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/sleeping-WklIMATB.webp            384.73 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/index-c2hg-Ivd.css                224.55 kB │ gzip:  37.27 kB
[35m@modrinth/app-frontend:build: [0mdist/assets/index-B4IxQwd8.js               2,272.17 kB │ gzip: 690.31 kB
[35m@modrinth/app-frontend:build: [0m
[35m@modrinth/app-frontend:build: [0m(!) Some chunks are larger than 500 kB after minification. Consider:
[35m@modrinth/app-frontend:build: [0m- Using dynamic import() to code-split the application
[35m@modrinth/app-frontend:build: [0m- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
[35m@modrinth/app-frontend:build: [0m- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
[35m@modrinth/app-frontend:build: [0m✓ built in 31.14s

[1m Tasks:    [32m[1m1 successful[0m, 1 total[0m
[1mCached:    [1m0 cached[0m, 1 total[0m
[1m  Time:    [1m34.047s[0m [0m

>                                                                               
[2K>   ...Finishing writing to cache...                                            
[2K   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.172
   Compiling serde v1.0.219
   Compiling autocfg v1.4.0
   Compiling shlex v1.3.0
   Compiling cfg-if v1.0.0
   Compiling zerocopy v0.8.25
   Compiling icu_normalizer_data v2.0.0
   Compiling icu_properties_data v2.0.0
   Compiling version_check v0.9.5
   Compiling lock_api v0.4.12
   Compiling thiserror v2.0.12
   Compiling stable_deref_trait v1.2.0
   Compiling typenum v1.18.0
   Compiling memchr v2.7.4
   Compiling parking_lot_core v0.9.10
   Compiling smallvec v1.15.0
   Compiling itoa v1.0.15
   Compiling siphasher v1.0.1
   Compiling foldhash v0.1.5
   Compiling phf_shared v0.11.3
   Compiling equivalent v1.0.2
   Compiling allocator-api2 v0.2.21
   Compiling jobserver v0.1.33
   Compiling getrandom v0.2.16
   Compiling serde_json v1.0.140
   Compiling rand_core v0.6.4
   Compiling cc v1.2.22
   Compiling hashbrown v0.15.3
   Compiling writeable v0.6.1
   Compiling litemap v0.8.0
   Compiling fnv v1.0.7
   Compiling scopeguard v1.2.0
   Compiling ryu v1.0.20
   Compiling siphasher v0.3.11
   Compiling quote v1.0.40
   Compiling syn v1.0.109
   Compiling indexmap v2.9.0
   Compiling syn v2.0.101
   Compiling thiserror v1.0.69
   Compiling getrandom v0.1.16
   Compiling ident_case v1.0.1
   Compiling getrandom v0.3.3
   Compiling strsim v0.11.1
   Compiling semver v1.0.26
   Compiling typeid v1.0.3
   Compiling ppv-lite86 v0.2.21
   Compiling parking_lot v0.12.3
   Compiling percent-encoding v2.3.1
   Compiling pin-project-lite v0.2.16
   Compiling rand_chacha v0.3.1
   Compiling num-conv v0.1.0
   Compiling time-core v0.1.4
   Compiling log v0.4.27
   Compiling form_urlencoded v1.2.1
   Compiling rand_core v0.5.1
   Compiling utf8_iter v1.0.4
   Compiling rand v0.8.5
   Compiling anyhow v1.0.98
   Compiling bytes v1.10.1
   Compiling phf_shared v0.8.0
   Compiling rand_pcg v0.2.1
   Compiling rand_chacha v0.2.2
   Compiling proc-macro-hack v0.5.20+deprecated
   Compiling rand v0.7.3
   Compiling phf_shared v0.10.0
   Compiling new_debug_unreachable v1.0.6
   Compiling byteorder v1.5.0
   Compiling phf_generator v0.11.3
   Compiling phf_generator v0.10.0
   Compiling phf_codegen v0.11.3
   Compiling string_cache_codegen v0.5.4
   Compiling toml_write v0.1.1
   Compiling precomputed-hash v0.1.1
   Compiling mac v0.1.1
   Compiling winnow v0.7.10
   Compiling phf_generator v0.8.0
   Compiling base64 v0.22.1
   Compiling phf_codegen v0.8.0
   Compiling futf v0.1.5
   Compiling markup5ever v0.14.1
   Compiling portable-atomic v1.11.0
   Compiling dtoa v1.0.10
   Compiling bitflags v1.3.2
   Compiling utf-8 v0.7.6
   Compiling dtoa-short v0.3.5
   Compiling selectors v0.24.0
   Compiling tendril v0.4.3
   Compiling aho-corasick v1.1.3
   Compiling indexmap v1.9.3
   Compiling synstructure v0.13.2
   Compiling darling_core v0.20.11
   Compiling unic-common v0.9.0
   Compiling matches v0.1.10
   Compiling camino v1.1.9
   Compiling convert_case v0.4.0
   Compiling alloc-no-stdlib v2.0.4
   Compiling regex-syntax v0.8.5
   Compiling nodrop v0.1.14
   Compiling unic-char-range v0.9.0
   Compiling alloc-stdlib v0.2.2
   Compiling servo_arc v0.2.0
   Compiling unic-char-property v0.9.0
   Compiling unic-ucd-version v0.9.0
   Compiling serde_derive_internals v0.29.1
   Compiling fxhash v0.2.1
   Compiling phf v0.8.0
   Compiling objc2-exception-helper v0.1.1
   Compiling powerfmt v0.2.0
   Compiling hashbrown v0.12.3
   Compiling schemars v0.8.22
   Compiling serde_derive v1.0.219
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.8.0
   Compiling zerovec-derive v0.11.1
   Compiling displaydoc v0.2.5
   Compiling thiserror-impl v2.0.12
   Compiling thiserror-impl v1.0.69
   Compiling darling_macro v0.20.11
   Compiling phf_macros v0.11.3
   Compiling phf_macros v0.10.0
   Compiling cssparser v0.29.6
   Compiling darling v0.20.11
   Compiling zerofrom v0.1.6
   Compiling serde_with_macros v3.13.0
   Compiling yoke v0.8.0
   Compiling phf v0.11.3
   Compiling ctor v0.2.9
   Compiling zerovec v0.11.2
   Compiling zerotrie v0.2.2
   Compiling phf v0.10.1
   Compiling cssparser-macros v0.6.1
   Compiling regex-automata v0.4.9
   Compiling match_token v0.1.0
   Compiling derive_more v0.99.20
   Compiling schemars_derive v0.8.22
   Compiling deranged v0.4.0
   Compiling tinystr v0.8.1
   Compiling icu_locale_core v2.0.0
   Compiling potential_utf v0.1.2
   Compiling icu_collections v2.0.0
   Compiling unic-ucd-ident v0.9.0
   Compiling brotli-decompressor v5.0.0
   Compiling icu_provider v2.0.0
   Compiling regex v1.11.1
   Compiling icu_properties v2.0.0
   Compiling icu_normalizer v2.0.0
   Compiling generic-array v0.14.7
   Compiling dyn-clone v1.0.19
   Compiling same-file v1.0.6
   Compiling dunce v1.0.5
   Compiling critical-section v1.2.0
   Compiling base64 v0.21.7
   Compiling once_cell v1.21.3
   Compiling walkdir v2.5.0
   Compiling idna_adapter v1.2.1
   Compiling uuid v1.17.0
   Compiling bitflags v2.9.1
   Compiling toml_datetime v0.6.9
   Compiling serde_spanned v0.6.8
   Compiling idna v1.0.3
   Compiling toml_edit v0.22.26
   Compiling string_cache v0.8.9
   Compiling cfb v0.7.3
   Compiling url v2.5.4
   Compiling cargo-platform v0.1.9
   Compiling jsonptr v0.6.3
   Compiling erased-serde v0.4.6
   Compiling cargo_metadata v0.19.2
   Compiling urlpattern v0.3.0
   Compiling swift-rs v1.0.7
   Compiling html5ever v0.29.1
   Compiling json-patch v3.0.1
   Compiling serde-untagged v0.1.7
   Compiling infer v0.19.0
   Compiling serde_with v3.13.0
   Compiling toml v0.8.22
   Compiling kuchikiki v0.8.8-speedreader
   Compiling brotli v8.0.1
   Compiling time v0.3.41
   Compiling http v1.3.1
   Compiling quick-xml v0.32.0
   Compiling glob v0.3.2
   Compiling objc2 v0.6.1
   Compiling objc2-encode v4.1.0
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling zeroize v1.8.1
   Compiling cpufeatures v0.2.17
   Compiling digest v0.10.7
   Compiling futures-core v0.3.31
   Compiling crossbeam-utils v0.8.21
   Compiling sha2 v0.10.9
   Compiling tokio-macros v2.5.0
   Compiling plist v1.7.1
   Compiling socket2 v0.5.9
   Compiling signal-hook-registry v1.4.5
   Compiling mio v1.0.3
   Compiling simd-adler32 v0.3.7
   Compiling block2 v0.6.1
   Compiling heck v0.5.0
   Compiling tokio v1.45.1
   Compiling tauri-utils v2.5.0
   Compiling dispatch2 v0.3.0
   Compiling objc2-core-foundation v0.3.1
   Compiling adler2 v2.0.0
   Compiling miniz_oxide v0.8.8
   Compiling crc32fast v1.4.2
   Compiling flate2 v1.1.2
   Compiling fdeflate v0.3.7
   Compiling slab v0.4.9
   Compiling core-foundation-sys v0.8.7
   Compiling png v0.17.16
   Compiling rand_core v0.9.3
   Compiling objc2-foundation v0.3.1
   Compiling ico v0.4.0
   Compiling rand_chacha v0.9.0
   Compiling rustc_version v0.4.1
   Compiling futures-io v0.3.31
   Compiling option-ext v0.2.0
   Compiling pkg-config v0.3.32
   Compiling dirs-sys v0.5.0
   Compiling embed-resource v3.0.2
   Compiling rand v0.9.1
   Compiling subtle v2.6.1
   Compiling tauri-winres v0.3.1
   Compiling dirs v6.0.0
   Compiling cargo_toml v0.22.1
   Compiling tracing-attributes v0.1.28
   Compiling futures-sink v0.3.31
   Compiling const-oid v0.9.6
   Compiling zlib-rs v0.5.1
   Compiling tauri-codegen v2.3.0
   Compiling tauri-plugin v2.3.0
   Compiling tracing-core v0.1.33
   Compiling time-macros v0.2.22
   Compiling tauri-build v2.3.0
   Compiling libz-rs-sys v0.5.1
   Compiling futures-macro v0.3.31
   Compiling cookie v0.18.1
   Compiling num-traits v0.2.19
   Compiling futures-task v0.3.31
   Compiling pin-utils v0.1.0
   Compiling raw-window-handle v0.6.2
   Compiling futures-util v0.3.31
   Compiling tracing v0.1.41
   Compiling crossbeam-channel v0.5.15
   Compiling dpi v0.1.2
   Compiling lazy_static v1.5.0
   Compiling core-foundation v0.10.0
   Compiling objc2-metal v0.3.1
   Compiling tauri v2.6.1
   Compiling objc2-quartz-core v0.3.1
   Compiling objc2-core-graphics v0.3.1
   Compiling objc2-cloud-kit v0.3.1
   Compiling objc2-core-image v0.3.1
   Compiling objc2-core-data v0.3.1
   Compiling foreign-types-macros v0.2.3
   Compiling foreign-types-shared v0.3.1
   Compiling core-graphics-types v0.2.0
   Compiling objc2-app-kit v0.3.1
   Compiling foreign-types v0.5.0
   Compiling tauri-runtime v2.7.0
   Compiling wry v0.52.1 (https://github.com/modrinth/wry?rev=21db186#21db1866)
   Compiling core-graphics v0.24.0
   Compiling ring v0.17.14
   Compiling unicode-segmentation v1.12.0
   Compiling mime v0.3.17
   Compiling atomic-waker v1.1.2
   Compiling tauri-runtime-wry v2.7.0
   Compiling dispatch v0.2.0
   Compiling parking v2.2.1
   Compiling keyboard-types v0.7.0
   Compiling futures-channel v0.3.31
   Compiling zstd-sys v2.0.15+zstd.1.5.7
   Compiling rustls-pki-types v1.12.0
   Compiling serialize-to-javascript-impl v0.1.1
   Compiling serde_repr v0.1.20
   Compiling serialize-to-javascript v0.1.1
   Compiling tauri-macros v2.3.1
   Compiling concurrent-queue v2.5.0
   Compiling http-range v0.1.5
   Compiling rustix v1.0.7
   Compiling vcpkg v0.2.15
   Compiling embed_plist v1.2.2
   Compiling httparse v1.10.1
   Compiling untrusted v0.9.0
   Compiling libsqlite3-sys v0.30.1
   Compiling event-listener v5.4.0
   Compiling errno v0.3.11
   Compiling rustls v0.23.27
   Compiling fastrand v2.3.0
   Compiling zstd-safe v7.2.4
   Compiling base64ct v1.7.3
   Compiling pem-rfc7468 v0.7.0
   Compiling tokio-util v0.7.15
   Compiling http-body v1.0.1
   Compiling system-configuration-sys v0.6.0
   Compiling der v0.7.10
   Compiling tower-service v0.3.3
   Compiling try-lock v0.2.5
   Compiling ipnet v2.11.0
   Compiling want v0.3.1
   Compiling spki v0.7.3
   Compiling h2 v0.4.10
   Compiling rustls-webpki v0.103.3
   Compiling webpki-roots v1.0.0
   Compiling tauri-plugin-fs v2.4.0
   Compiling core-foundation v0.9.4
   Compiling iana-time-zone v0.1.63
   Compiling unicase v2.8.1
   Compiling crc-catalog v2.4.0
   Compiling deflate64 v0.1.9
   Compiling libbz2-rs-sys v0.2.1
   Compiling bzip2 v0.6.0
   Compiling crc v3.3.0
   Compiling mime_guess v2.0.5
   Compiling hyper v1.6.0
   Compiling system-configuration v0.6.1
   Compiling chrono v0.4.41
   Compiling tokio-rustls v0.26.2
   Compiling tokio-stream v0.1.17
   Compiling webpki-roots v0.26.11
   Compiling pkcs8 v0.10.2
   Compiling crossbeam-queue v0.3.12
   Compiling event-listener-strategy v0.5.4
   Compiling futures-intrusive v0.5.0
   Compiling ff v0.13.1
   Compiling serde_urlencoded v0.7.1
   Compiling sync_wrapper v1.0.2
   Compiling either v1.15.0
   Compiling spin v0.9.8
   Compiling hashlink v0.10.0
   Compiling base16ct v0.2.0
   Compiling psl-types v2.0.11
   Compiling litrs v0.4.1
   Compiling tower-layer v0.3.3
   Compiling sqlx-core v0.8.6
   Compiling tower v0.5.2
   Compiling document-features v0.2.11
   Compiling publicsuffix v2.3.0
   Compiling sec1 v0.7.3
   Compiling flume v0.11.1
   Compiling group v0.13.0
   Compiling atoi v2.0.0
   Compiling hyper-util v0.1.14
   Compiling futures-executor v0.3.31
   Compiling futures-lite v2.6.0
   Compiling crypto-bigint v0.5.5
   Compiling bzip2-sys v0.1.13+1.0.8
   Compiling filetime v0.2.25
   Compiling encoding_rs v0.8.35
   Compiling data-encoding v2.9.0
   Compiling iri-string v0.7.8
   Compiling regex-syntax v0.6.29
   Compiling sqlx-sqlite v0.8.6
   Compiling tower-http v0.6.6
   Compiling objc2-web-kit v0.3.1
   Compiling tao v0.34.0
   Compiling muda v0.17.0
   Compiling window-vibrancy v0.6.0
   Compiling regex-automata v0.1.10
   Compiling elliptic-curve v0.13.8
   Compiling hyper-rustls v0.27.5
   Compiling zstd v0.13.3
   Compiling cookie_store v0.21.1
   Compiling async-channel v2.3.1
   Compiling async-compression v0.4.25
   Compiling http-body-util v0.1.3
   Compiling piper v0.2.4
   Compiling hmac v0.12.1
   Compiling tinyvec_macros v0.1.1
   Compiling moka v0.12.10
   Compiling overload v0.1.1
   Compiling async-task v4.7.1
   Compiling dotenvy v0.15.7
   Compiling hex v0.4.3
   Compiling blocking v1.6.1
   Compiling nu-ansi-term v0.46.0
   Compiling sqlx-macros-core v0.8.6
   Compiling reqwest v0.12.20
   Compiling tinyvec v1.9.0
   Compiling rfc6979 v0.4.0
   Compiling matchers v0.1.0
   Compiling async-lock v3.4.0
   Compiling tempfile v3.20.0
   Compiling sha1 v0.10.6
   Compiling signature v2.2.0
   Compiling tauri-plugin-os v2.3.0
   Compiling tauri-plugin-http v2.5.0
   Compiling tauri-plugin-updater v2.9.0
   Compiling tauri-plugin-window-state v2.3.0
   Compiling tauri-plugin-dialog v2.3.0
   Compiling tauri-plugin-opener v2.4.0
   Compiling tauri-plugin-deep-link v2.4.0
   Compiling sharded-slab v0.1.7
   Compiling tracing-log v0.2.0
   Compiling crossbeam-epoch v0.9.18
   Compiling enum-as-inner v0.6.1
   Compiling thread_local v1.1.8
   Compiling pin-project-internal v1.1.10
   Compiling async-trait v0.1.88
   Compiling fsevent-sys v4.1.0
   Compiling notify-types v2.0.0
   Compiling rfd v0.15.3
   Compiling half v1.8.3
   Compiling paste v1.0.15
   Compiling tagptr v0.2.0
   Compiling bumpalo v3.17.0
   Compiling pin-project v1.1.10
   Compiling hickory-proto v0.25.2
   Compiling zopfli v0.8.2
   Compiling serde_cbor v0.11.2
   Compiling notify v8.0.0
   Compiling tungstenite v0.26.2
   Compiling tracing-subscriber v0.3.19
   Compiling ecdsa v0.16.9
   Compiling bzip2 v0.5.2
   Compiling async-fs v2.1.2
   Compiling sqlx-macros v0.8.6
   Compiling primeorder v0.13.6
   Compiling objc2-osa-kit v0.3.1
   Compiling xattr v1.5.0
   Compiling uuid v0.8.2
   Compiling objc2-io-kit v0.3.1
   Compiling dispatch2 v0.2.0
   Compiling serde_bytes v0.11.17
   Compiling theseus v0.10.3 (/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/packages/app-lib)
   Compiling enumset_derive v0.11.0
   Compiling quartz_nbt_macros v0.1.1
   Compiling resolv-conf v0.7.4
   Compiling pathdiff v0.2.3
   Compiling hashbrown v0.14.5
   Compiling result v1.0.0
   Compiling void v1.0.2
   Compiling bytemuck v1.23.0
   Compiling data-url v0.3.1
   Compiling cesu8 v1.1.0
   Compiling rgb v0.8.50
   Compiling quartz_nbt v0.2.9
   Compiling enumset v1.1.6
   Compiling dashmap v6.1.0
   Compiling serde_ini v0.2.0
   Compiling hickory-resolver v0.25.2
   Compiling open v5.3.2
   Compiling ariadne v0.1.0 (/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/packages/ariadne)
   Compiling sysinfo v0.35.2
   Compiling osakit v0.3.1
   Compiling discord-rich-presence v0.2.5
   Compiling tar v0.4.44
   Compiling p256 v0.13.2
   Compiling async-walkdir v2.1.0
   Compiling zip v4.2.0
   Compiling tracing-error v0.2.1
   Compiling async-tungstenite v0.29.1
   Compiling notify-debouncer-mini v0.6.0
   Compiling async_zip v0.0.17
   Compiling chardetng v0.1.17
   Compiling daedalus v0.2.3 (/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/packages/daedalus)
   Compiling gethostname v1.0.2
   Compiling fs4 v0.13.1
   Compiling futures v0.3.31
   Compiling theseus_gui v0.10.3 (/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/apps/app)
   Compiling quick-xml v0.37.5
   Compiling os_info v3.11.0
   Compiling async-recursion v1.1.1
   Compiling formatx v0.2.4
   Compiling whoami v1.6.0
   Compiling sha1_smol v1.0.1
   Compiling sys-locale v0.3.2
   Compiling minisign-verify v0.2.3
   Compiling native-dialog v0.9.0
error: theseus@0.10.3: Gradle build failed with exit status: 1
error: failed to run custom build command for `theseus v0.10.3 (/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/packages/app-lib)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/target/release/build/theseus-43d26ce0ed14db64/build-script-build` (exit status: 1)
  --- stdout
  cargo::rerun-if-changed=java/gradle
  cargo::rerun-if-changed=java/src
  cargo::rerun-if-changed=java/build.gradle.kts
  cargo::rerun-if-changed=java/settings.gradle.kts
  cargo::rerun-if-changed=java/gradle.properties
  cargo::rustc-env=JAVA_JARS_DIR=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/source/target/aarch64-apple-darwin/release/build/theseus-8fcaa0526a5efe85/out/java/libs

  Welcome to Gradle 8.14.3!

  Here are the highlights of this release:
   - Java 24 support
   - GraalVM Native Image toolchain selection
   - Enhancements to test reporting
   - Build Authoring improvements

  For more details see https://docs.gradle.org/8.14.3/release-notes.html

  To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
  cargo::error=Gradle build failed with exit status: 1

  --- stderr

  FAILURE: Build failed with an exception.

  * What went wrong:
  Could not connect to the Gradle daemon.
  Daemon uid: f21f56e5-8e64-48b6-a347-f329319fca5d with diagnostics:
  Daemon pid: 11574
    log file: /private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.fq1spczSsg/daemon/8.14.3/daemon-11574.out.log
  ----- Last 20 lines from daemon log file - daemon-11574.out.log -----
  2025-08-12T03:12:27.629+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
  2025-08-12T03:12:27.629+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
  2025-08-12T03:12:27.629+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
  2025-08-12T03:12:27.689+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=f21f56e5-8e64-48b6-a347-f329319fca5d,javaHome=/nix/store/h0cxyw14754bjigimh5q52hylr6s7kjh-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.fq1spczSsg/daemon,pid=11574,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.u3ff9ChaJ3/keystore,-Djavax.net.ssl.trustStorePassword=QBASG5EQBCVI4K4G,-Duser.country=001,-Duser.language=en,-Duser.variant]
  2025-08-12T03:12:27.803+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [b48736ad-92f9-45dd-91bc-15584c8cb23b port:50332, addresses:[localhost/127.0.0.1]].
  2025-08-12T03:12:27.854+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Tue Aug 12 03:12:27 UTC 2025, with address: [b48736ad-92f9-45dd-91bc-15584c8cb23b port:50332, addresses:[localhost/127.0.0.1]]
  2025-08-12T03:12:27.854+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [b48736ad-92f9-45dd-91bc-15584c8cb23b port:50332, addresses:[localhost/127.0.0.1]]
  2025-08-12T03:12:27.855+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=f21f56e5-8e64-48b6-a347-f329319fca5d,javaHome=/nix/store/h0cxyw14754bjigimh5q52hylr6s7kjh-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.fq1spczSsg/daemon,pid=11574,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.u3ff9ChaJ3/keystore,-Djavax.net.ssl.trustStorePassword=QBASG5EQBCVI4K4G,-Duser.country=001,-Duser.language=en,-Duser.variant]
  2025-08-12T03:12:27.857+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [b48736ad-92f9-45dd-91bc-15584c8cb23b port:50332, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=f21f56e5-8e64-48b6-a347-f329319fca5d,javaHome=/nix/store/h0cxyw14754bjigimh5q52hylr6s7kjh-zulu-ca-jdk-11.0.24/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home,javaVersion=11,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.fq1spczSsg/daemon,pid=11574,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/private/tmp/nix-build-modrinth-app-unwrapped-0.10.3.drv-0/tmp.u3ff9ChaJ3/keystore,-Djavax.net.ssl.trustStorePassword=QBASG5EQBCVI4K4G,-Duser.country=001,-Duser.language=en,-Duser.variant]
  2025-08-12T03:12:27.893+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2025-08-12T03:12:27.900+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2025-08-12T03:12:27.904+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2025-08-12T03:12:27.906+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2025-08-12T03:12:27.907+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2025-08-12T03:12:27.914+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2025-08-12T03:12:27.915+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
  2025-08-12T03:12:27.917+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
  2025-08-12T03:12:27.927+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
  2025-08-12T03:12:27.929+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
  2025-08-12T03:12:27.930+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----


  * Try:
  > Run with --stacktrace option to get the stack trace.
  > Run with --info or --debug option to get more log output.
  > Run with --scan to get full insights.
  > Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app:
```
EDIT: Yep, builds fine when not sandboxed. That's a bit unfortunate though... ._.'
