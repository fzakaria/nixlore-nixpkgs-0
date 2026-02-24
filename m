From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 3.1.1 -> 3.1.3
Date: Tue, 24 Feb 2026 07:18:51 +0000
Message-ID: <493448.c3949727876@nixpkgs.nixlore.dev>
In-Reply-To: <493448@nixpkgs.nixlore.dev>
References: <493448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493448#issuecomment-3949727876
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493448`
Commit: [`1a6f8793f5b624c0b806a8a886486c3245ab0020`](https://github.com/NixOS/nixpkgs/commit/1a6f8793f5b624c0b806a8a886486c3245ab0020) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a6f8793f5b624c0b806a8a886486c3245ab0020..pull/493448/head))
Merge: [`4bab0bf7774338015f50c85bdf2443e81bacc9d7`](https://github.com/NixOS/nixpkgs/commit/4bab0bf7774338015f50c85bdf2443e81bacc9d7)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/22340155740

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruno
- bruno-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bruno
- bruno-cli

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- bruno-cli

  :white_check_mark: 1 package built:

- bruno

---

Error logs: `x86_64-darwin`

bruno-cli
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/a5hmnxk6pynwc3rxcii3gq5j54zaqy2d-nodejs-slim-22.22.0/bin/node&quot; &quot;/nix/store/6g0mbii48bgf11648i4kxzp789hvflz9-nodejs-slim-22.22.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-4005-3280789880/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-4005-3280789880/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-4005-3280789880/source/node_modules/canvas
npm error gyp ERR! node -v v22.22.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/a5hmnxk6pynwc3rxcii3gq5j54zaqy2d-nodejs-slim-22.22.0/bin/node /nix/store/6g0mbii48bgf11648i4kxzp789hvflz9-nodejs-slim-22.22.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-4005-3280789880/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-4005-3280789880/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-4005-3280789880/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/a5hmnxk6pynwc3rxcii3gq5j54zaqy2d-nodejs-slim-22.22.0/bin/node&quot; &quot;/nix/build/nix-4005-3280789880/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-4005-3280789880/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.22.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/qpm31pwjbj3h8grr56cz00a8zqy45rx2-bruno-cli-3.1.3-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- bruno-cli

  :white_check_mark: 1 package built:

- bruno

---

Error logs: `aarch64-darwin`

bruno-cli
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/a6ai7qa3srrmc7kgmjpzfyl53z91wh1c-nodejs-slim-22.22.0/bin/node&quot; &quot;/nix/store/nl101zjkh0rgmwn3mp0kr3qrh882q6s8-nodejs-slim-22.22.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-6271-424974353/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-6271-424974353/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-6271-424974353/source/node_modules/canvas
npm error gyp ERR! node -v v22.22.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/a6ai7qa3srrmc7kgmjpzfyl53z91wh1c-nodejs-slim-22.22.0/bin/node /nix/store/nl101zjkh0rgmwn3mp0kr3qrh882q6s8-nodejs-slim-22.22.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-6271-424974353/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-6271-424974353/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-6271-424974353/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/a6ai7qa3srrmc7kgmjpzfyl53z91wh1c-nodejs-slim-22.22.0/bin/node&quot; &quot;/nix/build/nix-6271-424974353/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-6271-424974353/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.22.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/qpm31pwjbj3h8grr56cz00a8zqy45rx2-bruno-cli-3.1.3-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
