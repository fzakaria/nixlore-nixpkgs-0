From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.7.0 -> 6.18.0
Date: Sun, 12 Oct 2025 21:47:51 +0000
Message-ID: <451376.c3395390985@nixpkgs.nixlore.dev>
In-Reply-To: <451376@nixpkgs.nixlore.dev>
References: <451376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451376#issuecomment-3395390985
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451376`
Commit: [`3362ee1d0c40fff8698d207524369ccc97318a9c`](https://github.com/NixOS/nixpkgs/commit/3362ee1d0c40fff8698d207524369ccc97318a9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3362ee1d0c40fff8698d207524369ccc97318a9c..pull/451376/head))
Merge: [`0685ad09ae89719db52421cf464af611d9ea4388`](https://github.com/NixOS/nixpkgs/commit/0685ad09ae89719db52421cf464af611d9ea4388)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18448709887

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- documenso
- pingvin-share.backend

  :white_check_mark: 5 packages built:

- ghostfolio
- linkwarden
- prisma
- prisma-engines
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Prisma schema loaded from packages/prisma/schema.prisma
Error:
Cannot find module &#x27;/build/source/node_modules/@prisma/client/runtime/query_engine_bg.postgresql.wasm-base64.js&#x27;
Require stack:
- /nix/store/l7r8bx262lw7kwwhvjdrswskcsrk7s06-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>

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
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/l7r8bx262lw7kwwhvjdrswskcsrk7s06-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- documenso
- pingvin-share.backend

  :white_check_mark: 4 packages built:

- ghostfolio
- prisma
- prisma-engines
- zipline

---

Error logs: `aarch64-linux`

documenso
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Prisma schema loaded from packages/prisma/schema.prisma
Error:
Cannot find module &#x27;/build/source/node_modules/@prisma/client/runtime/query_engine_bg.postgresql.wasm-base64.js&#x27;
Require stack:
- /nix/store/dd6hzwdb0952grn7i0zffg27bfmaa7l9-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>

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
- /nix/store/dd6hzwdb0952grn7i0zffg27bfmaa7l9-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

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
<pre>rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 1 minutes 39 seconds
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing npmBuildHook
warn The configuration property `package.json#prisma` is deprecated and will be removed in Prisma 7. Please migrate to a Prisma config file (e.g., `prisma.config.ts`).
For more information, see: https://pris.ly/prisma-config

Prisma schema loaded from packages/prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-17604-2901068260/source/node_modules/@prisma/client/runtime/query_engine_bg.postgresql.wasm-base64.js&#x27;
Require stack:
- /nix/store/zyb23kp621c281xn88cqxn0kv5n62rj4-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>

pingvin-share.backend
<pre>patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 1 minutes 55 seconds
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
Cannot find module &#x27;/nix/build/nix-17604-2901068262/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/zyb23kp621c281xn88cqxn0kv5n62rj4-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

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
<pre>patching script interpreter paths in node_modules
Finished npmConfigHook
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

Prisma schema loaded from packages/prisma/schema.prisma
Error:
Cannot find module &#x27;/nix/build/nix-21742-2007819215/source/node_modules/@prisma/client/runtime/query_engine_bg.postgresql.wasm-base64.js&#x27;
Require stack:
- /nix/store/75x4pgqb2py6w332v840w20lc06xpply-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>

pingvin-share.backend
<pre>patchPhase completed in 30 seconds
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
Cannot find module &#x27;/nix/build/nix-21742-2007819217/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/75x4pgqb2py6w332v840w20lc06xpply-prisma-6.17.1/lib/prisma/packages/cli/build/index.js

</pre>
