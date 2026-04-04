From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_prettier_3.6.2_=E2=86=92_3.8.1?=
Date: Sat, 04 Apr 2026 16:56:18 +0000
Message-ID: <488495.c4187405102@nixpkgs.nixlore.dev>
In-Reply-To: <488495@nixpkgs.nixlore.dev>
References: <488495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488495#issuecomment-4187405102
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an update for this? Or some way we can help?. `nodePackages.prettier` is not available anymore ("_nodePackages has been removed because it was unmaintainable within nixpkgs_"), so this package is the only way atm to get the latest prettier.

Help would be appreciated. This is the log from building the related MR:
```
❯ nix-build --attr prettier
this derivation will be built:
  /nix/store/24480b4zywy1aiam173kw3s3y3596gj4-prettier-3.8.1.drv
cannot build on 'ssh://victor@strong': error: failed to start SSH connection to 'strong': ssh: connect to host strong port 22: Connection timed out
building '/nix/store/24480b4zywy1aiam173kw3s3y3596gj4-prettier-3.8.1.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/7v64gc3ky0i84bzgdw26njwflmkzimgy-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/arwyadzhjn94m15q96lwhbjl8s0d5jyq-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: · Yarn 4.13.0
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 211ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0002: │ prettier@workspace:. doesn't provide @types/node (pd5d66d), requested by knip.
➤ YN0002: │ prettier@workspace:. doesn't provide rollup (pd38a67), requested by rollup-plugin-license.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0013: │ A package was added to the project, and 75 were removed (- 141.43 MiB).
➤ YN0000: └ Completed in 3s 566ms
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed in 3s 925ms
➤ YN0000: · Done with warnings in 7s 910ms
Running patchShebangs in between the Link and the Build step...
patching script interpreter paths in node_modules
node_modules/exit-x/test/fixtures/create-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh"
node_modules/open-editor/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh"
➤ YN0000: · Yarn 4.13.0
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 215ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0002: │ prettier@workspace:. doesn't provide @types/node (pd5d66d), requested by knip.
➤ YN0002: │ prettier@workspace:. doesn't provide rollup (pd38a67), requested by rollup-plugin-license.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 0s 218ms
➤ YN0000: ┌ Link step
➤ YN0007: │ esbuild@npm:0.27.0 must be built because it never has been before or the last one failed
➤ YN0007: │ unrs-resolver@npm:1.11.1 must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 0s 494ms
➤ YN0000: · Done with warnings in 1s 159ms
finished yarnBerryConfigHook
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
➤ YN0000: · Yarn 4.12.0
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed in 0s 213ms
➤ YN0000: ┌ Post-resolution validation
➤ YN0002: │ prettier@workspace:. doesn't provide @types/node (pd5d66d), requested by knip.
➤ YN0002: │ prettier@workspace:. doesn't provide rollup (pd38a67), requested by rollup-plugin-license.
➤ YN0086: │ Some peer dependencies are incorrectly met by your project; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
➤ YN0086: │ Some peer dependencies are incorrectly met by dependencies; run yarn explain peer-requirements for details.
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed in 0s 237ms
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed in 0s 280ms
➤ YN0000: · Done with warnings in 0s 975ms
[baseline-browser-mapping] The data in this module is over two months old.  To ensure accurate Baseline data, please update: `npm i baseline-browser-mapping@latest -D`
file:///build/source/node_modules/nano-spawn/source/result.js:40
                throw new SubprocessError(`Command failed with exit code ${exitCode}: ${command}`);
                      ^

SubprocessError: Command failed with exit code 1: yarn add '@oxc-parser/binding-wasm32-wasi@0.99.0'
    at checkFailure (file:///build/source/node_modules/nano-spawn/source/result.js:40:9)
    at getResult (file:///build/source/node_modules/nano-spawn/source/result.js:17:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async install (file:///build/source/scripts/build/build-oxc-wasm-parser.js:28:3)
    at async buildOxcWasmParser (file:///build/source/scripts/build/build-oxc-wasm-parser.js:82:30)
    at async file:///build/source/scripts/build/config.js:32:23 {
  exitCode: 1,
  stdout: '➤ YN0000: · Yarn 4.12.0\n' +
    '➤ YN0000: ┌ Resolution step\n' +
    '➤ YN0001: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com\n' +
    '    at ClientRequest.<anonymous> (/build/source/.yarn/releases/yarn-4.12.0.cjs:146:14258)\n' +
    '    at Object.onceWrapper (node:events:623:26)\n' +
    '    at ClientRequest.emit (node:events:520:35)\n' +
    '    at c.emit (/build/source/.yarn/releases/yarn-4.12.0.cjs:141:22975)\n' +
    '    at emitErrorEvent (node:_http_client:108:11)\n' +
    '    at TLSSocket.socketErrorListener (node:_http_client:575:5)\n' +
    '    at TLSSocket.emit (node:events:508:28)\n' +
    '    at emitErrorNT (node:internal/streams/destroy:170:8)\n' +
    '    at emitErrorCloseNT (node:internal/streams/destroy:129:3)\n' +
    '    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)\n' +
    '    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)\n' +
    '➤ YN0000: └ Completed in 7s 225ms\n' +
    '➤ YN0000: · Failed with errors in 7s 242ms',
  stderr: '',
  output: '➤ YN0000: · Yarn 4.12.0\n' +
    '➤ YN0000: ┌ Resolution step\n' +
    '➤ YN0001: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com\n' +
    '    at ClientRequest.<anonymous> (/build/source/.yarn/releases/yarn-4.12.0.cjs:146:14258)\n' +
    '    at Object.onceWrapper (node:events:623:26)\n' +
    '    at ClientRequest.emit (node:events:520:35)\n' +
    '    at c.emit (/build/source/.yarn/releases/yarn-4.12.0.cjs:141:22975)\n' +
    '    at emitErrorEvent (node:_http_client:108:11)\n' +
    '    at TLSSocket.socketErrorListener (node:_http_client:575:5)\n' +
    '    at TLSSocket.emit (node:events:508:28)\n' +
    '    at emitErrorNT (node:internal/streams/destroy:170:8)\n' +
    '    at emitErrorCloseNT (node:internal/streams/destroy:129:3)\n' +
    '    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)\n' +
    '    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)\n' +
    '➤ YN0000: └ Completed in 7s 225ms\n' +
    '➤ YN0000: · Failed with errors in 7s 242ms',
  command: "yarn add '@oxc-parser/binding-wasm32-wasi@0.99.0'",
  durationMs: 7656.060719
}
```
