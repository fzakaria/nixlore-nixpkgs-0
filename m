From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 3.5.1 -> 3.5.2
Date: Tue, 14 Jul 2026 10:00:37 +0000
Message-ID: <541737.c4967871992@nixpkgs.nixlore.dev>
In-Reply-To: <541737@nixpkgs.nixlore.dev>
References: <541737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541737#issuecomment-4967871992
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried using nixpkgs-review-gha to run review on aarch64-darwin but it seems stuck at `bruno-cli> created dist/utils/index.d.ts` . Not sure if it's an issue with GitHub Actions itself.

https://github.com/Holiu618/nixpkgs-review-gha/actions/runs/29320710941/job/87045139131

Log
```

[08](https://github.com/Holiu618/nixpkgs-review-gha/actions/runs/29320710941/job/87045139131#step:6:1508)
bruno-cli> Running phase: buildPhase
bruno> packages/bruno-app/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/jsonpath-plus/bin/jsonpath-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/@babel/preset-env/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/@babel/helper-create-regexp-features-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-app/node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-common/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-common/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-common/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-common/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-converters/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-converters/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-electron/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-electron/node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-electron/node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-electron/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-electron/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-filestore/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-filestore/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-js/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-js/node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-schema-types/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-schema-types/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-tests/node_modules/fast-xml-parser/src/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> packages/bruno-tests/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/5k61vl9srrky4fg1an3j3p2cd80max5x-nodejs-22.23.1/bin/node"
bruno> Running phase: buildPhase
bruno> rebuilt dependencies successfully
bruno-cli> rebuilt dependencies successfully
bruno> 
bruno> > @usebruno/common@0.1.0 prebuild
bruno> > npm run clean
bruno> 
bruno-cli> 
bruno-cli> > @usebruno/common@0.1.0 prebuild
bruno-cli> > npm run clean
bruno-cli> 
bruno> 
bruno> > @usebruno/common@0.1.0 clean
bruno> > rimraf dist
bruno> 
bruno-cli> 
bruno-cli> > @usebruno/common@0.1.0 clean
bruno-cli> > rimraf dist
bruno-cli> 
bruno> 
bruno> > @usebruno/common@0.1.0 build
bruno> > rollup -c rollup.config.js
bruno> 
bruno-cli> 
bruno-cli> > @usebruno/common@0.1.0 build
bruno-cli> > rollup -c rollup.config.js
bruno-cli> 
bruno> 
bruno> src/index.ts → dist/cjs/index.js, dist/esm/index.js...
bruno-cli> 
bruno-cli> src/index.ts → dist/cjs/index.js, dist/esm/index.js...
bruno> created dist/cjs/index.js, dist/esm/index.js in 16.9s
bruno> 
bruno> src/index.ts → dist/index.d.ts...
bruno-cli> created dist/cjs/index.js, dist/esm/index.js in 17.1s
bruno-cli> 
bruno-cli> src/index.ts → dist/index.d.ts...
bruno> created dist/index.d.ts in 2.2s
bruno> 
bruno> src/runner/index.ts → dist/runner/cjs/index.js, dist/runner/esm/index.js...
bruno-cli> created dist/index.d.ts in 2.3s
bruno-cli> 
bruno-cli> src/runner/index.ts → dist/runner/cjs/index.js, dist/runner/esm/index.js...
bruno> created dist/runner/cjs/index.js, dist/runner/esm/index.js in 2s
bruno> 
bruno> src/runner/index.ts → dist/runner/index.d.ts...
bruno-cli> created dist/runner/cjs/index.js, dist/runner/esm/index.js in 2.2s
bruno-cli> 
bruno-cli> src/runner/index.ts → dist/runner/index.d.ts...
bruno> created dist/runner/index.d.ts in 3.2s
bruno> 
bruno> src/utils/index.ts → dist/utils/cjs/index.js, dist/utils/esm/index.js...
bruno-cli> created dist/runner/index.d.ts in 3.2s
bruno-cli> 
bruno-cli> src/utils/index.ts → dist/utils/cjs/index.js, dist/utils/esm/index.js...
bruno> created dist/utils/cjs/index.js, dist/utils/esm/index.js in 1.9s
bruno> 
bruno> src/utils/index.ts → dist/utils/index.d.ts...
bruno-cli> created dist/utils/cjs/index.js, dist/utils/esm/index.js in 2.2s
bruno-cli> 
bruno-cli> src/utils/index.ts → dist/utils/index.d.ts...
bruno> created dist/utils/index.d.ts in 2.7s
bruno-cli> created dist/utils/index.d.ts in 2.3s
```
