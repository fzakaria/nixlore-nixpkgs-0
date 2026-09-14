From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.25.0 -> 11.27.0
Date: Mon, 14 Sep 2026 07:02:59 +0000
Message-ID: <562270.c5660253246@nixpkgs.nixlore.dev>
In-Reply-To: <562270@nixpkgs.nixlore.dev>
References: <562270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562270#issuecomment-5660253246
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562270`
Commit: `f7d292b38ab2cc89ff172a703bfc34ff43beec92`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  ❌ 1 package failed to build:

- chiri

  ✅ 112 packages built:

- astro-language-server
- firecrawl-cli
- firecrawl-mcp
- emmet-language-server
- fmd-server
- authelia
- bichon
- ghost-cli
- ghostfolio
- element-web (element-web-unwrapped)
- ansible-language-server
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.weather-forecast-card
- backrest
- immich-cli
- it-tools
- agent-browser
- element-call
- katex
- karakeep
- kulala-fmt
- lessc
- gitea
- matrix-authentication-service
- jxscout
- cdxgen
- bat-extras.prettybat
- autobrr
- nezha-theme-user
- ni
- obsidian-headless
- openlist
- nezha
- lemmy-ui
- oxlint
- pgrok
- pnpm (pnpm_11)
- feishin-web
- prettier
- prettier-plugin-tailwindcss
- prisma_7
- prometheus
- misskey
- papra
- dep-scan
- python314Packages.trailbase
- qui
- n8n
- python313Packages.trailbase
- rmfakecloud
- rustfs
- element-desktop
- sing-box-dashboard
- clash-verge-rev
- sketchybar-app-font
- sone
- bookorbit
- murmure
- stylelint-lsp
- aonsoku
- motrix-next
- siyuan
- tabby-agent
- t3code
- styx
- folo
- taler-merchant
- taler-challenger
- taler-wallet-core
- taler-sync
- taze
- taler-mdb
- tests.pnpm.opencloud.idp-web
- tests.pnpm.opencloud.web
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tinyauth
- trailbase
- tests.pnpm.pnpm-workspaces.legacy
- tranquil-pds-frontend
- vencord
- vesktop
- vencord-web-extension
- umami
- sparkle
- vscode-extensions.oxc.oxc-vscode
- vtsls
- waypaper-engine
- woodpecker-server
- your_spotify
- webcord-vencord
- vue-language-server
- splayer-next
- ttnn-visualizer
- gitify
- zulip
- vimPlugins.nvim-vtsls
- deadlock-mod-manager
- pear-desktop
- readest
- renovate
- wox
- netbird-ui
- podman-desktop
- feishin
- python314Packages.django-filingcabinet
- froide
- signal-desktop
- python313Packages.django-filingcabinet
- immich
- froide-govplan
- esphome-device-builder

`chiri` seems to override pnpm and apply some kind of patch. That fails with 11.26.0
