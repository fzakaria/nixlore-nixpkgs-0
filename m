From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw_export: fix builds on nodejs24
Date: Tue, 02 Jun 2026 19:57:17 +0000
Message-ID: <518250.c4606520049@nixpkgs.nixlore.dev>
In-Reply-To: <518250@nixpkgs.nixlore.dev>
References: <518250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518250#issuecomment-4606520049
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518250`
Commit: [`0b53a255b4d9da5fe9bf8aec04e8f5c73098ba89`](https://github.com/NixOS/nixpkgs/commit/0b53a255b4d9da5fe9bf8aec04e8f5c73098ba89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b53a255b4d9da5fe9bf8aec04e8f5c73098ba89..pull/518250/head))
Merge: [`44915545d1000e21ead5d3641e2ce65ac16703b5`](https://github.com/NixOS/nixpkgs/commit/44915545d1000e21ead5d3641e2ce65ac16703b5)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26844172037

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- excalidraw_export

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- excalidraw_export

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- excalidraw_export

---

excalidraw_export
<pre>npm error gyp ERR! cwd /nix/build/nix-13090-1832722076/source/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node /nix/store/sdf3j9ni3x1j6vns4hb1yrf75pi41xp9-nodejs-slim-24.15.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-13090-1832722076/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-13090-1832722076/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-13090-1832722076/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node&quot; &quot;/nix/build/nix-13090-1832722076/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-13090-1832722076/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/sw4ij04wp2aq2i3rbqsci5gxyhkziyhk-excalidraw_export-1.1.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- excalidraw_export

---

excalidraw_export
<pre>npm error gyp ERR! cwd /nix/build/nix-13524-3400818946/source/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node /nix/store/l5hp40l8wa03j18zbnfpbabvp5d4lw82-nodejs-slim-24.15.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-13524-3400818946/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-13524-3400818946/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-13524-3400818946/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node&quot; &quot;/nix/build/nix-13524-3400818946/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-13524-3400818946/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/sw4ij04wp2aq2i3rbqsci5gxyhkziyhk-excalidraw_export-1.1.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
