From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 13 Sep 2025 12:06:19 +0000
Message-ID: <442505.c3288192004@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3288192004
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overridden `vips` required by `zipline` is also failing on master, `n8n` just takes too long.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442505 --skip-package n8n`
Commit: `28132d0470643439bfca12e151295d21df86babc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zipline

  :white_check_mark: 55 packages built:

- apache-answer
- authelia
- bash-language-server
- bumpp
- equibop
- equicord
- fedistar
- folo
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- memos
- moonlight
- ni
- openlist
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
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
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vue-language-server
- webcord-vencord
- youtube-music
