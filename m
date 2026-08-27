From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.22.0 -> 11.25.0
Date: Thu, 27 Aug 2026 09:50:44 +0000
Message-ID: <556837.c5437305814@nixpkgs.nixlore.dev>
In-Reply-To: <556837@nixpkgs.nixlore.dev>
References: <556837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556837#issuecomment-5437305814
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556837`
Commit: `885eec7d540fc7b2a4c782b34c2050b6495f3a52`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- openclaw

  :x: 1 package failed to build:

- prettier-plugin-tailwindcss

  :white_check_mark: 93 packages built:

- ansible-language-server
- aonsoku
- astro-language-server
- authelia
- autobrr
- backrest
- bichon
- chiri
- clash-verge-rev
- deadlock-mod-manager
- element-desktop
- element-web (element-web-unwrapped)
- emmet-language-server
- feishin
- feishin-web
- firecrawl-cli
- firecrawl-mcp
- fmd-server
- folo
- froide
- froide-govplan
- ghostfolio
- gitea
- gitify
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.weather-forecast-card
- immich
- immich-cli
- it-tools
- karakeep
- kulala-fmt
- lemmy-ui
- lessc
- matrix-authentication-service
- misskey
- murmure
- netbird-ui
- nezha
- nezha-theme-user
- obsidian-headless
- openlist
- oxlint
- papra
- pear-desktop
- pgrok
- pnpm (pnpm_11)
- podman-desktop
- prisma_7
- prometheus
- python313Packages.django-filingcabinet
- python313Packages.trailbase
- python314Packages.django-filingcabinet
- python314Packages.trailbase
- qui
- readest
- renovate
- rmfakecloud
- rustfs
- signal-desktop
- siyuan
- sketchybar-app-font
- sone
- sparkle
- stylelint-lsp
- styx
- t3code
- tabby-agent
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- taze
- tests.pnpm.opencloud.idp-web
- tests.pnpm.opencloud.web
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tinyauth
- trailbase
- tranquil-pds-frontend
- vencord
- vencord-web-extension
- vesktop
- vscode-extensions.oxc.oxc-vscode
- vtsls
- vue-language-server
- waypaper-engine
- webcord-vencord
- woodpecker-server
- wox
- your_spotify
- zulip

---

prettier-plugin-tailwindcss
<pre>ℹ dist/index.d.mts              1.41 kB │ gzip:   0.51 kB
ℹ 11 files, total: 3315.94 kB
✔ Build complete in 1582ms
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Packages are copied from the content-addressable store to the virtual store.
  Content-addressable store is at: /build/tmp.XQ963Yvz08/v11
  Virtual store is at:             ../../nix/store/z3hvzixlsl9sar035qmjd1birf118bjq-prettier-plugin-tailwindcss-0.8.1/lib/node_modules/prettier-plugin-tailwindcss/node_modules/.pnpm
[WARN] Deployment with a shared lockfile has failed. If this is a bug, please report it at &lt;https://github.com/pnpm/pnpm/issues&gt;.
As a workaround, add the following to pnpm-workspace.yaml:

  forceLegacyDeploy: true
[ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with &quot;frozen-lockfile&quot; because pnpm-lock.yaml is not up to date with &lt;ROOT&gt;/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use &quot;pnpm install --no-frozen-lockfile&quot;

  Failure reason:
  specifiers in the lockfile don&#x27;t match specifiers in package.json:
* 17 dependencies were added: @ianvs/prettier-plugin-sort-imports@*, @prettier/plugin-hermes@*, @prettier/plugin-oxc@*, @prettier/plugin-pug@*, @shopify/prettier-plugin-liquid@*, @trivago/prettier-plugin-sort-imports@*, @zackad/prettier-plugin-twig@*, prettier@^3.0, prettier-plugin-astro@*, prettier-plugin-css-order@*, prettier-plugin-jsdoc@*, prettier-plugin-marko@*, prettier-plugin-multiline-arrays@*, prettier-plugin-organize-attributes@*, prettier-plugin-organize-imports@*, prettier-plugin-sort-imports@*, prettier-plugin-svelte@*
</pre>
