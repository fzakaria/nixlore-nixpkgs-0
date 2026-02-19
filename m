From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [25.11] prisma_7, prisma-engines_7: init at 7.2.0
Date: Thu, 19 Feb 2026 15:24:37 +0000
Message-ID: <492116.c3927970887@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116#issuecomment-3927970887
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk I'm still running nixpkgs-review locally, but pingvin-share has been removed in unstable and is currently failing in hydra for 25.11, so seems unrelated: https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.pingvin-share.backend.x86_64-linux

EDIT:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492116`
Commit: `3b2f6ad700b8830341bbf064667c6407ddc89738`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pingvin-share.backend

  :white_check_mark: 9 packages built:

- documenso
- ghostfolio
- linkwarden
- prisma-engines_6
- prisma-engines_7
- prisma_6
- prisma_7
- umami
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
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to &quot;openssl-1.1.x&quot;.
Please manually install OpenSSL and try installing Prisma again.
Environment variables loaded from prisma/.env
Prisma schema loaded from prisma/schema.prisma
Error:
Cannot find module &#x27;/build/backend/node_modules/@prisma/client/runtime/query_engine_bg.sqlite.wasm-base64.js&#x27;
Require stack:
- /nix/store/2rbjia99cy8iz1x2fga3f54svv17ky16-prisma_6-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>
