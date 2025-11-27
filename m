From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.18.0 -> 6.19.0
Date: Thu, 27 Nov 2025 14:06:57 +0000
Message-ID: <458913.c3586053478@nixpkgs.nixlore.dev>
In-Reply-To: <458913@nixpkgs.nixlore.dev>
References: <458913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458913#issuecomment-3586053478
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#458913](https://github.com/NixOS/nixpkgs/pull/458913)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458913`
Commit: [`156a7dd5342df2801bd03a80c63e825819a0e000`](https://github.com/NixOS/nixpkgs/commit/156a7dd5342df2801bd03a80c63e825819a0e000) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/156a7dd5342df2801bd03a80c63e825819a0e000..pull/458913/head))
Merge: [`669c3f99dd39340c0a9b02ac72e0ed4f85dc56b1`](https://github.com/NixOS/nixpkgs/commit/669c3f99dd39340c0a9b02ac72e0ed4f85dc56b1)

Logs: https://github.com/aqrln/nixpkgs-review-gha/actions/runs/19731025136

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
- /nix/store/77qkhydy3q8vl1vjxndv78s6kaxrqb8d-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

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
- /nix/store/xmy85v1rvwgqc1qw1mhqrc6pb449hcxc-prisma-6.19.0/lib/prisma/packages/cli/build/index.js

</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- documenso
- ghostfolio
- pingvin-share.backend
- prisma

  :white_check_mark: 1 package built:

- prisma-engines

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- documenso
- ghostfolio
- pingvin-share.backend
- prisma

  :white_check_mark: 1 package built:

- prisma-engines
