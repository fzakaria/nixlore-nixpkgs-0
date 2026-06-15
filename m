From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: 12.3.0 -> 13.0.0
Date: Mon, 15 Jun 2026 23:23:17 +0000
Message-ID: <531129.c4713299633@nixpkgs.nixlore.dev>
In-Reply-To: <531129@nixpkgs.nixlore.dev>
References: <531129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531129#issuecomment-4713299633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531129`
Commit: `f104359e69b356bf422962eae70dd97e93525dc0`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- matrix-appservice-discord

  :x: 1 package failed to build:

- documenso

  :white_check_mark: 24 packages built:

- anytype
- balena-cli
- cdxgen
- code-server
- dep-scan
- devcontainer
- github-desktop
- immich
- karakeep
- librechat
- marktext
- n8n
- node-gyp
- nodehun
- overseerr
- paisa
- paperless-ngx
- papra
- rocketchat-desktop
- sharedown
- signal-desktop
- t3code
- vscode-js-debug
- zipline

---

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node /nix/store/mm1a1wnphf568znv8jsz1gf4476yjhzm-nodejs-slim-24.15.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Linux 6.18.35
npm error node-pre-gyp ERR! command &quot;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
