From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.18.0 -> 6.19.0
Date: Wed, 05 Nov 2025 22:36:51 +0000
Message-ID: <458913.c3493890070@nixpkgs.nixlore.dev>
In-Reply-To: <458913@nixpkgs.nixlore.dev>
References: <458913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458913#issuecomment-3493890070
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#458913](https://github.com/NixOS/nixpkgs/pull/458913)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458913`
Commit: [`156a7dd5342df2801bd03a80c63e825819a0e000`](https://github.com/NixOS/nixpkgs/commit/156a7dd5342df2801bd03a80c63e825819a0e000) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/156a7dd5342df2801bd03a80c63e825819a0e000..pull/458913/head))
Merge: [`b0a6731252264ff6a06f10677ba563b95471db1a`](https://github.com/NixOS/nixpkgs/commit/b0a6731252264ff6a06f10677ba563b95471db1a)

Logs: https://github.com/Daste745/nixpkgs-review-gha/actions/runs/19114320447

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pingvin-share.backend

  :white_check_mark: 6 packages built:

- documenso
- ghostfolio
- linkwarden
- prisma
- prisma-engines
- zipline

---

Error logs: `x86_64-linux`

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/hk98w52mjs3mq6c2svvh01zcqggxx9cx-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pingvin-share.backend

  :white_check_mark: 5 packages built:

- documenso
- ghostfolio
- prisma
- prisma-engines
- zipline

---

Error logs: `aarch64-linux`

pingvin-share.backend
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/p917pilr77p4n2403799xr2rr90qdx5l-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- documenso
- pingvin-share.backend

  :white_check_mark: 3 packages built:

- ghostfolio
- prisma
- prisma-engines

---

Error logs: `x86_64-darwin`

documenso
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-14925-4035818221/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-14925-4035818221/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-14925-4035818221/source/node_modules/canvas
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node /nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-14925-4035818221/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-14925-4035818221/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-14925-4035818221/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/mh8lhrbhxnpxflx984l48c9hjwbpab8v-nodejs-22.20.0/bin/node&quot; &quot;/nix/build/nix-14925-4035818221/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-14925-4035818221/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.20.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

pingvin-share.backend
<pre>patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 7 minutes 26 seconds
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-14925-4035818223/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/awda4ck99xvnvs1cm95gy7dh22an1fms-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- documenso
- pingvin-share.backend

  :white_check_mark: 3 packages built:

- ghostfolio
- prisma
- prisma-engines

---

Error logs: `aarch64-darwin`

documenso
<pre>npm error gyp ERR! System Darwin 24.6.0
npm error gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;build&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot; &quot;--module=/nix/build/nix-5463-2620750420/source/node_modules/canvas/build/Release/canvas.node&quot; &quot;--module_name=canvas&quot; &quot;--module_path=/nix/build/nix-5463-2620750420/source/node_modules/canvas/build/Release&quot; &quot;--napi_version=10&quot; &quot;--node_abi_napi=napi&quot; &quot;--napi_build_version=0&quot; &quot;--node_napi_label=node-v127&quot;
npm error gyp ERR! cwd /nix/build/nix-5463-2620750420/source/node_modules/canvas
npm error gyp ERR! node -v v22.20.0
npm error gyp ERR! node-gyp -v v11.2.0
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node /nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/nix/build/nix-5463-2620750420/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/nix/build/nix-5463-2620750420/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v127&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-5463-2620750420/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
npm error node-pre-gyp ERR! System Darwin 24.6.0
npm error node-pre-gyp ERR! command &quot;/nix/store/4whakvkkpcgbdzxl1y32vq7rb73k4faq-nodejs-22.20.0/bin/node&quot; &quot;/nix/build/nix-5463-2620750420/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /nix/build/nix-5463-2620750420/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v22.20.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

pingvin-share.backend
<pre>patchPhase completed in 59 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-5463-2620750422/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/iw9x60ixlk21z53zz3zbyjcww6pk75sc-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

</pre>
