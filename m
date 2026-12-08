From: "YTG1234" <YTG1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sonarr
Date: Tue, 08 Dec 2026 11:23:00 +0000
Message-ID: <599199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599199
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Fails on `aarch64-darwin`, tested on commit `9166c1c574e359658c018c4a8a852ded7e553a18`. Can be reproduced with e.g.
```sh
$ nix-build 'https://github.com/NixOS/nixpkgs/archive/9166c1c574e359658c018c4a8a852ded7e553a18.tar.gz' --attr sonarr
```
or using the flake interface
```sh
$ nix build 'https://github.com/NixOS/nixpkgs/archive/9166c1c574e359658c018c4a8a852ded7e553a18.tar.gz'#sonarr
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8lqcd3f7qpwynhmdd1b4rd3mi249qvkc-source-patched
source root is source-patched
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/Sonarr.RuntimePatches/Sonarr.RuntimePatches.csproj (in 79 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Common/Sonarr.Common.csproj (in 135 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.SignalR/Sonarr.SignalR.csproj (in 153 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Core/Sonarr.Core.csproj (in 158 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/Sonarr.Http/Sonarr.Http.csproj (in 163 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/Sonarr.Api.V3/Sonarr.Api.V3.csproj (in 163 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/Sonarr.Api.V5/Sonarr.Api.V5.csproj (in 166 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Host/Sonarr.Host.csproj (in 170 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Console/Sonarr.Console.csproj (in 172 ms).
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Mono/Sonarr.Mono.csproj (in 128 ms).
  1 of 2 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Test.Common/Sonarr.Test.Common.csproj (in 174 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Api.Test/Sonarr.Api.Test.csproj (in 174 ms).
  6 of 8 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Test.Dummy/Sonarr.Test.Dummy.csproj (in 59 ms).
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Common.Test/Sonarr.Common.Test.csproj (in 199 ms).
  8 of 10 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Core.Test/Sonarr.Core.Test.csproj (in 256 ms).
  3 of 4 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Host.Test/Sonarr.Host.Test.csproj (in 228 ms).
  8 of 9 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Libraries.Test/Sonarr.Libraries.Test.csproj (in 248 ms).
  3 of 4 projects are up-to-date for restore.
  Determining projects to restore...
  Restored /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/src/NzbDrone.Mono.Test/Sonarr.Mono.Test.csproj (in 226 ms).
  11 of 12 projects are up-to-date for restore.
  Determining projects to restore...
  All projects are up-to-date for restore.
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/zcq7nq7rs9ai3fc9drvg3yf1735z3bzg-offline".
✨  Done in 0.02s.
yarn install v1.22.22
[1/4] 🔍  Resolving packages...
(node:63459) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
[2/4] 🚚  Fetching packages...
warning chart.js@4.5.1: The engine "pnpm" appears to be invalid.
[3/4] 🔗  Linking dependencies...
[4/4] 🔨  Building fresh packages...
warning Ignored scripts due to flag.
✨  Done in 5.71s.
patching script interpreter paths in node_modules
node_modules/vite-css-modules/dist/cli/index.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/errno/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/errno/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/rolldown/bin/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/less/bin/lessc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/prettier/bin-prettier.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/flat-cache/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/baseline-browser-mapping/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/stylus/bin/stylus: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/probe-image-size/node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/stylelint/bin/stylelint.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/typed-css-modules/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/typed-css-modules/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash"
node_modules/ajv/scripts/info: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash"
node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh"
node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/asklr1x3aywnyrkmn8s28a6yq4qa81r6-nodejs-24.22.3/bin/node"
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
  Sonarr.RuntimePatches -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.RuntimePatches.dll
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.SignalR -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.SignalR.dll
  Sonarr.Http -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Http.dll
  Sonarr.Api.V5 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V5.dll
  Sonarr.Api.V3 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V3.dll
  Sonarr.Host -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Host.dll
  Sonarr.Console -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:06.76
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Mono -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Mono.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:00.50
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.SignalR -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.SignalR.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.Http -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Http.dll
  Sonarr.Api.V5 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V5.dll
  Sonarr.Api.V3 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V3.dll
  Sonarr.Api.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Api.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.12
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Test.Dummy -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Dummy.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.SignalR -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.SignalR.dll
  Sonarr.Http -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Http.dll
  Sonarr.Api.V5 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V5.dll
  Sonarr.Api.V3 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V3.dll
  Sonarr.Host -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Host.dll
  Sonarr.Common.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Common.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.83
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.Core.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Core.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:04.68
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.SignalR -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.SignalR.dll
  Sonarr.Http -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Http.dll
  Sonarr.Api.V5 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V5.dll
  Sonarr.Api.V3 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V3.dll
  Sonarr.Host -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Host.dll
  Sonarr.Host.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Host.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.06
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.Libraries.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Libraries.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:00.76
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Test.Dummy -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Dummy.dll
  Sonarr.Mono -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Mono.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll
  Sonarr.SignalR -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.SignalR.dll
  Sonarr.Http -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Http.dll
  Sonarr.Api.V5 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V5.dll
  Sonarr.Api.V3 -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Api.V3.dll
  Sonarr.Host -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Host.dll
  Sonarr.Common.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Common.Test.dll
  Sonarr.Mono.Test -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Mono.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.64
  Sonarr.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Common.dll
  Sonarr.Core -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_output/net10.0/osx-arm64/Sonarr.Core.dll
  Sonarr.Test.Common -> /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Test.Common.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:00.54
yarn run v1.22.22
$ yarn clean
$ rimraf ./_output/UI && rimraf --glob "**/*.js.map"
$ vite build
vite v8.3.4 building client environment for production...

/Content/Fonts/fonts.css doesn't exist at build time, it will remain unchanged to be resolved at runtime
✓ 3964 modules transformed.
computing gzip size...
_output/UI/index.html                               2.92 kB │ gzip:   1.21 kB
_output/UI/assets/fuse.worker-BCrWcMcP.js          27.22 kB
_output/UI/assets/index-CZzlBAKv.css               23.25 kB │ gzip:   4.81 kB
_output/UI/assets/bootstrap-B4pwMoQ4.css          244.83 kB │ gzip:  43.05 kB
_output/UI/assets/group-by-CGHoBw-e.js              0.87 kB │ gzip:   0.54 kB │ map:     4.76 kB
_output/UI/assets/rolldown-runtime-C0FnF6B9.js      1.29 kB │ gzip:   0.71 kB
_output/UI/assets/preload-helper-CRzLMJPS.js        1.53 kB │ gzip:   0.80 kB
_output/UI/assets/path-IS_TyMFq.js                 14.85 kB │ gzip:   5.73 kB │ map:    82.44 kB
_output/UI/assets/index-tnuxsJ8O.js                37.63 kB │ gzip:  13.51 kB │ map:   210.08 kB
_output/UI/assets/moment-CrORqOie.js               62.49 kB │ gzip:  20.31 kB │ map:   266.35 kB
_output/UI/assets/momentLocales-DuYVQ2Sr.js       238.35 kB │ gzip:  58.70 kB │ map:   619.52 kB
_output/UI/assets/bootstrap-BwtRuABR.js         2,787.68 kB │ gzip: 655.10 kB │ map: 9,092.33 kB

[plugin builtin:vite-reporter]
(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rolldownOptions.output.codeSplitting to improve chunking: https://rolldown.rs/reference/OutputOptions.codeSplitting
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 1.29s
✨  Done in 2.79s.
Finished dotnetBuildHook
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing dotnetCheckHook
Test run for /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v10.0)
A total of 1 test files matched the specified pattern.
NUnit Adapter 6.3.1.0: Test execution started
Running selected tests in /nix/var/nix/b/7xscmkz1w58wz4kkzdwnsfz8as/source-patched/_tests/net10.0/osx-arm64/Sonarr.Api.Test.dll
   NUnit3TestExecutor discovered 40 of 40 NUnit test cases using Current Discovery mode, Non-Explicit run
11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_for_local_address_without_forwarded_headers("192.168.1.50") ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_for_local_address_without_forwarded_headers("192.168.1.50") ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_for_local_address_without_forwarded_headers("10.0.0.5") ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_for_local_address_without_forwarded_headers("10.0.0.5") ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_when_trusted_proxy_resolved_a_local_client ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_bypass_authentication_when_trusted_proxy_resolved_a_local_client ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_a_truncated_proxy_chain ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_a_truncated_proxy_chain ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("127.0.0.1") ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("127.0.0.1") ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("192.168.1.50") ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("192.168.1.50") ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("10.0.0.5") ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("10.0.0.5") ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_public_address_without_forwarded_headers ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_for_public_address_without_forwarded_headers ---

  Passed should_bypass_authentication_for_local_address_without_forwarded_headers("127.0.0.1") [107 ms]
  Passed should_bypass_authentication_for_local_address_without_forwarded_headers("192.168.1.50") [4 ms]
  Passed should_bypass_authentication_for_local_address_without_forwarded_headers("10.0.0.5") [< 1 ms]
  Passed should_bypass_authentication_when_trusted_proxy_resolved_a_local_client [< 1 ms]
  Passed should_not_bypass_authentication_for_a_truncated_proxy_chain [< 1 ms]
  Passed should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("127.0.0.1") [< 1 ms]
  Passed should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("192.168.1.50") [< 1 ms]
  Passed should_not_bypass_authentication_for_forwarded_headers_from_an_untrusted_peer("10.0.0.5") [< 1 ms]
  Passed should_not_bypass_authentication_for_public_address_without_forwarded_headers [< 1 ms]
11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_when_authentication_is_required ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_when_authentication_is_required ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_when_trusted_proxy_resolved_a_public_client ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.Authentication.UiAuthorizationHandlerFixture.should_not_bypass_authentication_when_trusted_proxy_resolved_a_public_client ---

  Passed should_not_bypass_authentication_when_authentication_is_required [< 1 ms]
  Passed should_not_bypass_authentication_when_trusted_proxy_resolved_a_public_client [< 1 ms]
  Passed Validate_passes_when_max_size_is_within_limits [3 ms]
  Passed Validate_passes_when_min_size_is_within_limits [3 ms]
  Passed Validate_passes_when_preferred_size_is_null_and_other_sizes_are_valid [3 ms]
  Passed Validate_passes_when_preferred_size_equals_limits [3 ms]
  Passed Validate_passes_when_preferred_size_is_valid_within_limits [< 1 ms]
  Passed Validate_fails_when_min_size_is_below_min_limit [15 ms]
  Passed Validate_fails_when_all_sizes_are_provided_and_invalid [15 ms]
  Passed Validate_fails_when_min_size_is_above_preferred_size_and_below_limit [15 ms]
  Passed Validate_fails_when_preferred_size_is_below_min_size_and_above_max_size [15 ms]
  Passed Validate_fails_when_max_size_is_below_preferred_size_and_above_limit [15 ms]
11:11:06.1 Info: --- Start: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.schema_should_have_nested_fields ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.schema_should_have_nested_fields ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.schema_should_have_proper_fields ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.schema_should_have_proper_fields ---

11:11:06.1 Info: --- Start: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.should_return_field_for_every_property ---
11:11:06.1 Info: --- End: NzbDrone.Api.Test.ClientSchemaTests.SchemaBuilderFixture.should_return_field_for_every_property ---

11:11:06.5 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_for_pem_with_wrong_key ---
11:11:06.6 Debug: Invalid SSL certificate file or key. The key contents do not contain a PEM, the content is malformed, or the key does not match the certificate. System.Security.Cryptography.CryptographicException: The key contents do not contain a PEM, the content is malformed, or the key does not match the certificate.
 ---> System.ArgumentException: The provided key does not match the public key for this certificate. (Parameter 'privateKey')
   at System.Security.Cryptography.X509Certificates.RSACertificateExtensions.CopyWithPrivateKey(X509Certificate2 certificate, RSA privateKey)
   at System.Security.Cryptography.X509Certificates.X509Certificate2.ExtractKeyFromPem[TAlg](ReadOnlySpan`1 keyPem, Func`2 factory, Func`2 import)
   --- End of inner exception stack trace ---
   at System.Security.Cryptography.X509Certificates.X509Certificate2.ExtractKeyFromPem[TAlg](ReadOnlySpan`1 keyPem, Func`2 factory, Func`2 import)
   at System.Security.Cryptography.X509Certificates.X509Certificate2.ExtractKeyFromPem[TAlg](ReadOnlySpan`1 keyPem, ReadOnlySpan`1 labels, Func`2 factory, Func`2 import)
   at System.Security.Cryptography.X509Certificates.X509Certificate2.CreateFromPem(ReadOnlySpan`1 certPem, ReadOnlySpan`1 keyPem)
   at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 18
   at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_for_pem_with_wrong_key ---

11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_for_pkcs12_with_wrong_password ---
11:11:06.6 Debug: Invalid SSL certificate file or password. The certificate data cannot be read with the provided password, the password may be incorrect. System.Security.Cryptography.CryptographicException: The certificate data cannot be read with the provided password, the password may be incorrect.
   at System.Security.Cryptography.X509Certificates.X509CertificateLoader.ThrowWithHResult(String message, Int32 hResult)
   at System.Security.Cryptography.X509Certificates.X509CertificateLoader.ReadCertsAndKeys(BagState& bagState, ReadOnlyMemory`1 data, ReadOnlySpan`1& password, Pkcs12LoaderLimits loaderLimits)
   at System.Security.Cryptography.X509Certificates.X509CertificateLoader.LoadPkcs12Collection(ReadOnlyMemory`1 data, ReadOnlySpan`1 password, X509KeyStorageFlags keyStorageFlags, Pkcs12LoaderLimits loaderLimits)
   at System.Security.Cryptography.X509Certificates.X509CertificateLoader.LoadFromFile[T](String path, ReadOnlySpan`1 password, X509KeyStorageFlags keyStorageFlags, Pkcs12LoaderLimits loaderLimits, LoadFromFileFunc`1 loader)
   at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 34
   at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_for_pkcs12_with_wrong_password ---

11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_when_cert_path_is_null ---
11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_fails_when_cert_path_is_null ---

11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate ---
11:11:06.6 Debug: Invalid SSL certificate file or key. No error. Interop+AppleCrypto+AppleCommonCryptoCryptographicException: No error.
   at System.Security.Cryptography.X509Certificates.SecTrustChainPal.Execute(DateTime verificationTime, Boolean allowNetwork, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationFlag revocationFlag)
   at System.Security.Cryptography.X509Certificates.ChainPal.BuildChain(Boolean useMachineContext, ICertificatePal cert, X509Certificate2Collection extraStore, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationMode revocationMode, X509RevocationFlag revocationFlag, X509Certificate2Collection customTrustStore, X509ChainTrustMode trustMode, DateTime verificationTime, TimeSpan timeout, Boolean disableAia)
   at System.Security.Cryptography.X509Certificates.X509Chain.Build(X509Certificate2 certificate, Boolean throwOnException)
   at System.Net.Security.SslStreamCertificateContext.Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, Boolean offline, SslCertificateTrust trust, Boolean noOcspFetch)
   at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 48
   at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate ---

11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---
11:11:06.6 Debug: Invalid SSL certificate file or password. No error. Interop+AppleCrypto+AppleCommonCryptoCryptographicException: No error.
   at System.Security.Cryptography.X509Certificates.SecTrustChainPal.Execute(DateTime verificationTime, Boolean allowNetwork, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationFlag revocationFlag)
   at System.Security.Cryptography.X509Certificates.ChainPal.BuildChain(Boolean useMachineContext, ICertificatePal cert, X509Certificate2Collection extraStore, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationMode revocationMode, X509RevocationFlag revocationFlag, X509Certificate2Collection customTrustStore, X509ChainTrustMode trustMode, DateTime verificationTime, TimeSpan timeout, Boolean disableAia)
   at System.Security.Cryptography.X509Certificates.X509Chain.Build(X509Certificate2 certificate, Boolean throwOnException)
   at System.Net.Security.SslStreamCertificateContext.Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, Boolean offline, SslCertificateTrust trust, Boolean noOcspFetch)
   at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 48
   at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---

  Passed Validate_fails_when_max_size_exceeds_max_limit [15 ms]
  Passed schema_should_have_nested_fields [17 ms]
  Passed schema_should_have_proper_fields [1 ms]
  Passed should_return_field_for_every_property [< 1 ms]
  Passed validate_fails_for_pem_with_wrong_key [14 ms]
  Passed validate_fails_for_pkcs12_with_wrong_password [1 ms]
  Passed validate_fails_when_cert_path_is_null [< 1 ms]
  Failed validate_passes_for_valid_pem_certificate [31 ms]
  Error Message:
   FluentValidation.TestHelper.ValidationTestException : Expected no validation errors
----
Validation Errors:
[0]: Invalid SSL certificate file or key. No error.

  Errors: System.Collections.Generic.List`1[FluentValidation.Results.ValidationFailure]
  Stack Trace:
     at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveValidationError(IEnumerable`1 errors, String propertyName, Boolean shouldNormalizePropertyName) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 250
   at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveAnyValidationErrors[T](TestValidationResult`1 testValidationResult) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 183
   at NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate() in ./NzbDrone.Api.Test/Http/Validation/CertificateValidatorTests.cs:line 56
   at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args)
   at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr)
1)    at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveValidationError(IEnumerable`1 errors, String propertyName, Boolean shouldNormalizePropertyName) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 250
   at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveAnyValidationErrors[T](TestValidationResult`1 testValidationResult) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 183
   at NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate() in ./NzbDrone.Api.Test/Http/Validation/CertificateValidatorTests.cs:line 56
   at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args)
   at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr)

  Standard Output Messages:
 11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate ---
 11:11:06.6 Debug: Invalid SSL certificate file or key. No error. Interop+AppleCrypto+AppleCommonCryptoCryptographicException: No error.
    at System.Security.Cryptography.X509Certificates.SecTrustChainPal.Execute(DateTime verificationTime, Boolean allowNetwork, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationFlag revocationFlag)
    at System.Security.Cryptography.X509Certificates.ChainPal.BuildChain(Boolean useMachineContext, ICertificatePal cert, X509Certificate2Collection extraStore, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationMode revocationMode, X509RevocationFlag revocationFlag, X509Certificate2Collection customTrustStore, X509ChainTrustMode trustMode, DateTime verificationTime, TimeSpan timeout, Boolean disableAia)
    at System.Security.Cryptography.X509Certificates.X509Chain.Build(X509Certificate2 certificate, Boolean throwOnException)
    at System.Net.Security.SslStreamCertificateContext.Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, Boolean offline, SslCertificateTrust trust, Boolean noOcspFetch)
    at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 48
    at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
 11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate ---


  Failed validate_passes_for_valid_pkcs12_certificate [40 ms]
  Error Message:
   FluentValidation.TestHelper.ValidationTestException : Expected no validation errors
----
Validation Errors:
[0]: Invalid SSL certificate file or password. No error.

  Errors: System.Collections.Generic.List`1[FluentValidation.Results.ValidationFailure]
  Stack Trace:
     at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveValidationError(IEnumerable`1 errors, String propertyName, Boolean shouldNormalizePropertyName) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 250
   at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveAnyValidationErrors[T](TestValidationResult`1 testValidationResult) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 183
   at NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate() in ./NzbDrone.Api.Test/Http/Validation/CertificateValidatorTests.cs:line 70
   at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args)
   at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr)
1)    at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveValidationError(IEnumerable`1 errors, String propertyName, Boolean shouldNormalizePropertyName) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 250
   at FluentValidation.TestHelper.ValidationTestExtension.ShouldNotHaveAnyValidationErrors[T](TestValidationResult`1 testValidationResult) in C:\Projects\FluentValidation\src\FluentValidation\TestHelper\ValidatorTestExtensions.cs:line 183
   at NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate() in ./NzbDrone.Api.Test/Http/Validation/CertificateValidatorTests.cs:line 70
   at System.Reflection.MethodBaseInvoker.InterpretedInvoke_Method(Object obj, IntPtr* args)
   at System.Reflection.MethodBaseInvoker.InvokeWithNoArgs(Object obj, BindingFlags invokeAttr)

  Standard Output Messages:
 11:11:06.6 Info: --- Start: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---
 11:11:06.6 Debug: Invalid SSL certificate file or password. No error. Interop+AppleCrypto+AppleCommonCryptoCryptographicException: No error.
    at System.Security.Cryptography.X509Certificates.SecTrustChainPal.Execute(DateTime verificationTime, Boolean allowNetwork, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationFlag revocationFlag)
    at System.Security.Cryptography.X509Certificates.ChainPal.BuildChain(Boolean useMachineContext, ICertificatePal cert, X509Certificate2Collection extraStore, OidCollection applicationPolicy, OidCollection certificatePolicy, X509RevocationMode revocationMode, X509RevocationFlag revocationFlag, X509Certificate2Collection customTrustStore, X509ChainTrustMode trustMode, DateTime verificationTime, TimeSpan timeout, Boolean disableAia)
    at System.Security.Cryptography.X509Certificates.X509Chain.Build(X509Certificate2 certificate, Boolean throwOnException)
    at System.Net.Security.SslStreamCertificateContext.Create(X509Certificate2 target, X509Certificate2Collection additionalCertificates, Boolean offline, SslCertificateTrust trust, Boolean noOcspFetch)
    at NzbDrone.Common.Http.SslCertificateLoader.LoadCertificateContext(String certPath, String keyPath, String certPassword) in ./NzbDrone.Common/Http/SslCertificateLoader.cs:line 48
    at Sonarr.Http.Validation.CertificateValidator.IsValid(PropertyValidatorContext context) in ./Sonarr.Http/Validation/CertificateValidator.cs:line 38
 11:11:06.6 Info: --- End: NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate ---


11:11:06.7 Info: --- Start: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episode_without_file_when_episode_file_was_deleted ---
11:11:06.7 Info: --- End: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episode_without_file_when_episode_file_was_deleted ---

11:11:06.7 Info: --- Start: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episodes_without_file_when_episode_file_was_deleted ---
11:11:06.7 Info: --- End: NzbDrone.Api.Test.v5.Episodes.EpisodeControllerFixture.should_return_episodes_without_file_when_episode_file_was_deleted ---

  Passed should_return_first_season_as_season_number [3 ms]
  Passed should_return_negative_season_number_when_there_are_no_seasons [< 1 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_null [13 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_string [2 ms]
  Passed should_deserialize_releaseprofile_v3_ignored_string_array [< 1 ms]
  Passed should_throw_with_bad_releaseprofile_v3_ignored_type [1 ms]
  Passed should_return_episode_without_file_when_episode_file_was_deleted [17 ms]
  Passed should_return_episodes_without_file_when_episode_file_was_deleted [1 ms]
  Passed should_group_episodes_by_season [10 ms]
  Passed should_return_empty_seasons_when_queue_item_has_no_episodes [< 1 ms]

Test Run Failed.
Total tests: 40
     Passed: 38
     Failed: 2
 Total time: 1.0130 Seconds
VSTEST_ARTIFACTS_DIRECTORY environment variable was not found, falling back to a user-private temporary directory. This is most likely caused by an outdated Microsoft.NET.Test.Sdk package reference in the test project.
```
### Additional context

Curiously the hash of the derivation is different on my system than the one on Hydra: `nkv5ikgzzbw3wp80d9ic4jl4crg34ghx` locally, `y1yq1lpx4pl1l8bddfv679dmid4prg27` on Hydra.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.8.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/[username]/.config/nix/nix.conf:/Users/[username]/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/[username]/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xnn6mpsx1vw8wgv7a53vabz63wd0gg01-lix-2.95.4/share`
 - nixpkgs: `/nix/store/21znw7y9migznwlc8hbqyv8wjp0kz8ld-source`

### Notify maintainers

@purcell
@tie
@niklaskorz
@karaolidis
@nyanloutre

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599199
