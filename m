From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pnpm_10: 10.23.0 -> 10.24.0
Date: Fri, 28 Nov 2025 21:23:09 +0000
Message-ID: <465959.r3520069398@nixpkgs.nixlore.dev>
In-Reply-To: <465959@nixpkgs.nixlore.dev>
References: <465959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465959#pullrequestreview-3520069398
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465959`
Commit: `c963fa7d0468ff991d992c026a9a04a2d02b3280`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pingvin-share.backend

  :white_check_mark: 75 packages built:

- apache-answer
- atuin-desktop
- authelia
- bash-language-server
- bumpp
- cdxgen
- changelogen
- conventional-changelog-cli
- cspell
- dep-scan
- dep-scan.dist
- documenso
- e-search
- equibop
- equicord
- fedistar
- feishin
- folo
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- ghostfolio
- gitbutler
- gitea
- gitea.data
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- linkwarden
- memos
- moonlight
- n8n
- ni
- nrm
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- prisma
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- sftool-gui
- signal-desktop
- splayer
- svelte-check
- svelte-language-server
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vue-language-server
- webcord-vencord
- youtube-music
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
- /nix/store/x86s3hzbckr67yp64nqgfrl4wzhy0jk7-prisma-6.18.0/lib/prisma/packages/cli/build/index.js

</pre>

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
