From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicati: Cannot build duplicati due to ngclient build failed with exit code 1 on aarch64-darwin
Date: Wed, 01 Jul 2026 12:18:42 +0000
Message-ID: <537023.c4854680687@nixpkgs.nixlore.dev>
In-Reply-To: <537023@nixpkgs.nixlore.dev>
References: <537023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537023#issuecomment-4854680687
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More relevant log from build process of ngclient when ran `nix log /nix/store/sfcwa1w4f1697j5d7g4hfncg5dhdn4vh-ngclient-0.0.225.drv`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/llsn437y6nf74nypzhmck9a7v4fx5a1a-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /nix/var/nix/builds/nix-9726-723304997/source/package-lock.json and /nix/store/0qc2rxghj83h8hx2mp01150824ybrx20-ngclient-0.0.225-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/0qc2rxghj83h8hx2mp01150824ybrx20-ngclient-0.0.225-npm-deps
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

added 499 packages, and audited 500 packages in 2s

121 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/is-inside-container/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/errno/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/errno/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/make-dir/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/wawoff2/bin/woff2_compress.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/wawoff2/bin/woff2_decompress.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular-devkit/architect/bin/architect.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular-devkit/architect/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular-devkit/architect/bin/architect.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/rolldown/bin/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/less/bin/lessc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/compiler-cli/bundles/src/bin/ng_xi18n.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/compiler-cli/src/bin/ngc.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/compiler-cli/src/bin/ng_xi18n.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/cli/bin/ng.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/bundles/src/translate/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/bundles/src/migrate/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/bundles/src/extract/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/src/translate/cli.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/src/migrate/cli.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@angular/localize/tools/src/extract/cli.d.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/baseline-browser-mapping/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/pacote/bin/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@rollup/wasm-node/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@hey-api/shared/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@hey-api/openapi-ts/bin/run.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/giget/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/msgpackr-extract/bin/download-prebuilds.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/lmdb/bin/download-prebuilds.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@npmcli/promise-spawn/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@npmcli/run-script/lib/node-gyp-bin/node-gyp: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/sh"
node_modules/@npmcli/installed-package-contents/bin/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@npmcli/git/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/image-size/bin/image-size.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@ship-ui/core/bin/ship-fg.ts: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/4iw87ni8zbr4yar90zcy8r2aqmih9hk8-bun-1.3.13/bin/bun"
node_modules/@ship-ui/core/bin/mcp/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@ship-ui/core/bin/ship-fg.mjs: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/4iw87ni8zbr4yar90zcy8r2aqmih9hk8-bun-1.3.13/bin/bun"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-gyp/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/sh"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/@parcel/watcher/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/ng-packagr/src/cli/main.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/sh"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node"
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing npmBuildHook
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.[39m

> @duplicati/ngclient@0.0.225 build:prod
> bun run gen:font & ng build ngclient --configuration production

[0m[2m[35m$[0m [2m[1mship-fg --src='./projects/ngclient/src' --out='./projects/ngclient/src/assets' --rootPath='./'[0m
[?25l[0mFollowing icons does not exist in font: 
  [ [0m[32m"information"[0m[0m ]
Font & CSS (Generated/Compressed size): 14.03 KB/12.67 KB
Time taken:  126.24ms
 
[2K[G
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 23 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 23 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 23 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
(node:10710) Warning: File descriptor 22 opened in unmanaged mode twice
(node:10710) Warning: File descriptor 22 closed but not opened in unmanaged mode
[?25hInitial chunk files   | Names                 |  Raw size | Estimated transfer size
chunk-K5XGRFWJ.js     | -                     | 195.10 kB |                57.59 kB
chunk-CJKZ27FM.js     | -                     | 153.64 kB |                31.75 kB
styles-S2CJL4OY.css   | styles                | 116.50 kB |                16.54 kB
chunk-CQJRBQ6I.js     | -                     |  78.95 kB |                19.56 kB
chunk-YF6JHIN5.js     | -                     |  59.17 kB |                16.05 kB
chunk-GA3CAVSK.js     | -                     |  45.44 kB |                 9.00 kB
chunk-XWML36YQ.js     | -                     |  40.87 kB |                10.11 kB
chunk-HDDAGHHE.js     | -                     |  21.67 kB |                 6.24 kB
chunk-KNSQLQC6.js     | -                     |  18.44 kB |                 3.81 kB
chunk-V2UO7ES2.js     | -                     |  12.94 kB |                 4.04 kB
main-S64CL44W.js      | main                  |  11.80 kB |                 3.88 kB
chunk-UIVZWXBK.js     | -                     |   9.56 kB |                 2.64 kB
chunk-OP7MDR2B.js     | -                     |   9.22 kB |                 2.87 kB
chunk-PDZNQW6F.js     | -                     |   6.53 kB |                 2.00 kB
chunk-NUV5LHQV.js     | -                     |   4.12 kB |                 1.06 kB
chunk-E4CYVUYG.js     | -                     |   2.94 kB |               989 bytes
chunk-NE255HQN.js     | -                     |   2.01 kB |               764 bytes
chunk-2YUSBRXY.js     | -                     |   1.79 kB |               615 bytes
chunk-PEOYNJJM.js     | -                     |   1.63 kB |               704 bytes
chunk-COEGVUM3.js     | -                     | 931 bytes |               931 bytes
chunk-7CGTOI24.js     | -                     | 618 bytes |               618 bytes
chunk-BPHX6VXP.js     | -                     | 597 bytes |               597 bytes
chunk-6Q6SSTBK.js     | -                     | 585 bytes |               585 bytes
chunk-B4QFOJXL.js     | -                     | 559 bytes |               559 bytes
polyfills-7RKI4BGK.js | polyfills             | 534 bytes |               534 bytes
chunk-YS4B2B5N.js     | -                     | 466 bytes |               466 bytes

                      | Initial total         | 796.60 kB |               194.49 kB

Lazy chunk files      | Names                 |  Raw size | Estimated transfer size
chunk-SKLSR5GH.js     | -                     | 217.85 kB |               159.85 kB
chunk-O2L2FRYE.js     | -                     | 132.58 kB |                27.72 kB
chunk-EVEI25GQ.js     | -                     |  47.76 kB |                 7.62 kB
chunk-VQLI7RDY.js     | changelog-component   |  40.90 kB |                11.73 kB
chunk-EBKOJDCT.js     | log-component         |  39.84 kB |                 7.71 kB
chunk-5UJN5SN4.js     | settings-component    |  37.42 kB |                 9.26 kB
chunk-2EX5HS5X.js     | -                     |  33.66 kB |                 9.56 kB
chunk-6WX2UOAN.js     | -                     |  29.42 kB |                 7.55 kB
chunk-TV7OB7Y4.js     | home-component        |  27.86 kB |                 6.66 kB
chunk-N5XYG3QW.js     | status-component      |  23.92 kB |                 5.43 kB
chunk-VZNLMGYP.js     | -                     |  20.30 kB |                 4.67 kB
chunk-JBX7YYME.js     | destination-component |  20.16 kB |                 5.14 kB
chunk-ZXBKGNJU.js     | layout-component      |  18.80 kB |                 4.87 kB
chunk-EXAZ4QZR.js     | -                     |  18.55 kB |                 4.79 kB
chunk-T7RMSUHE.js     | destinations          |  15.46 kB |                 4.19 kB
...and 53 more lazy chunks files. Use "--verbose" to show all the files.

Application bundle generation complete. [3.275 seconds] - 2026-07-01T12:07:36.313Z


ERROR: `npm run build:prod [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:prod) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
```
