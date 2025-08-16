From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: fix build at 3.0.2
Date: Sat, 16 Aug 2025 01:16:03 +0000
Message-ID: <433937.c3193097721@nixpkgs.nixlore.dev>
In-Reply-To: <433937@nixpkgs.nixlore.dev>
References: <433937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433937#issuecomment-3193097721
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433937`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/17002513304

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nodehun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nodehun

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nodehun

---

Error logs: `x86_64-darwin`

nodehun
<pre>npm error gyp ERR! System Darwin 23.6.0
npm error gyp ERR! command "/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node" "/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--module=/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-x64/fse.node" "--module_name=fse" "--module_path=/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-x64" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v127"
npm error gyp ERR! cwd /nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents
npm error gyp ERR! node -v v22.17.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node /nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --module=/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-x64/fse.node --module_name=fse --module_path=/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-x64 --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/node_modules/node-pre-gyp/lib/util/compile.js:83:29)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 23.6.0
npm error node-pre-gyp ERR! command "/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node" "/nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents/node_modules/node-pre-gyp/bin/node-pre-gyp" "install" "--fallback-to-build"
npm error node-pre-gyp ERR! cwd /nix/build/nix-build-nodehun-3.0.2.drv-4881-428549624/source/node_modules/fsevents
npm error node-pre-gyp ERR! node -v v22.17.0
npm error node-pre-gyp ERR! node-pre-gyp -v v0.12.0
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/3613h6vha560486vh1mj82dyq9mz43rw-nodehun-3.0.2-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nodehun

---

Error logs: `aarch64-darwin`

nodehun
<pre>npm error gyp ERR! System Darwin 23.6.0
npm error gyp ERR! command "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node" "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--module=/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-arm64/fse.node" "--module_name=fse" "--module_path=/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-arm64" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v127"
npm error gyp ERR! cwd /nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents
npm error gyp ERR! node -v v22.17.0
npm error gyp ERR! node-gyp -v v11.0.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node /nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --module=/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-arm64/fse.node --module_name=fse --module_path=/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/lib/binding/Release/node-v127-darwin-arm64 --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127' (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/node_modules/node-pre-gyp/lib/util/compile.js:83:29)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 23.6.0
npm error node-pre-gyp ERR! command "/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node" "/nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents/node_modules/node-pre-gyp/bin/node-pre-gyp" "install" "--fallback-to-build"
npm error node-pre-gyp ERR! cwd /nix/build/nix-build-nodehun-3.0.2.drv-4467-1695383616/source/node_modules/fsevents
npm error node-pre-gyp ERR! node -v v22.17.0
npm error node-pre-gyp ERR! node-pre-gyp -v v0.12.0
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/3613h6vha560486vh1mj82dyq9mz43rw-nodehun-3.0.2-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
