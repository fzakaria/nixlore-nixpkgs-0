From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-oss: init at 1.104.3
Date: Sat, 04 Oct 2025 16:04:17 +0000
Message-ID: <445245.c3368379336@nixpkgs.nixlore.dev>
In-Reply-To: <445245@nixpkgs.nixlore.dev>
References: <445245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445245#issuecomment-3368379336
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the logs from the runner:
```
...
code-oss> node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/sh"
code-oss> node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/nopt/examples/my-program.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> node_modules/gulp-azure-storage/bin/upload.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/3scj3c1qxh5iclf8jy5hbl9pki40y77n-nodejs-22.19.0/bin/node"
code-oss> npm error code 1
code-oss> npm error path /nix/build/nix-14565-4218536707/source/node_modules/@vscode/sqlite3
code-oss> npm error command failed
code-oss> npm error command sh -c node-gyp rebuild
code-oss> npm error A complete log of this run can be found in: /nix/build/nix-14565-4218536707/cache/_logs/2025-10-04T14_58_32_652Z-debug-0.log
code-oss> patching script interpreter paths in node_modules
code-oss> Error: Cannot find module 'ternary-stream'
code-oss> Require stack:
code-oss> - /nix/build/nix-14565-4218536707/source/build/lib/util.js
code-oss> - /nix/build/nix-14565-4218536707/source/build/gulpfile.js
code-oss> - /nix/build/nix-14565-4218536707/source/gulpfile.js
code-oss>     at Function._resolveFilename (node:internal/modules/cjs/loader:1383:15)
code-oss>     at defaultResolveImpl (node:internal/modules/cjs/loader:1025:19)
code-oss>     at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1030:22)
code-oss>     at Function._load (node:internal/modules/cjs/loader:1192:37)
code-oss>     at TracingChannel.traceSync (node:diagnostics_channel:322:14)
code-oss>     at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
code-oss>     at Module.require (node:internal/modules/cjs/loader:1463:12)
code-oss>     at require (node:internal/modules/helpers:147:16)
code-oss>     at Object.<anonymous> (/nix/build/nix-14565-4218536707/source/build/lib/util.js:38:42)
code-oss>     at Module._compile (node:internal/modules/cjs/loader:1706:14) {
code-oss>   code: 'MODULE_NOT_FOUND',
code-oss>   requireStack: [
code-oss>     '/nix/build/nix-14565-4218536707/source/build/lib/util.js',
code-oss>     '/nix/build/nix-14565-4218536707/source/build/gulpfile.js',
code-oss>     '/nix/build/nix-14565-4218536707/source/gulpfile.js'
code-oss>   ]
code-oss> }
```
