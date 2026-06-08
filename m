From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] treewide: update pnpm_9 to pnpm_10
Date: Mon, 08 Jun 2026 18:01:29 +0000
Message-ID: <529548.c4651900452@nixpkgs.nixlore.dev>
In-Reply-To: <529548@nixpkgs.nixlore.dev>
References: <529548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529548#issuecomment-4651900452
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529548`
Commit: `2c8c8026cd5882d8d22d3bf52341df0734409c34`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- bat-extras.prettybat
- dokieli
- dorion
- jxscout
- openspec
- overlayed
- parca
- pgrok
- piped
- prettier
- rmfakecloud
- rquickshare
- serve
- shadcn
- sketchybar-app-font
- slimevr
- syncyomi
- tabby-agent
- tailwindcss-language-server
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- taze
- wealthfolio
- your_spotify
- zigbee2mqtt

  :white_check_mark: 17 packages built:

- aonsoku
- artalk
- autoprefixer
- backrest
- daed
- emmet-language-server
- etherpad-lite
- firezone-gui-client
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- flood
- garage-webui
- immich-kiosk
- lemmy-ui
- meshtastic-web
- n8n-nodes-evolution-api

---

dorion
<pre>package-import-method=clone-or-copy
platform=linux
registry=https://registry.npmjs.org/
store-dir=/build/tmp.Fo7PQwCCYS
user-agent=pnpm/10.34.0 npm/? node/v24.15.0 linux x64

 ERR_PNPM_ABORTED_REMOVE_MODULES_DIR_NO_TTY  Aborted removal of modules directory due to no TTY

If you are running pnpm in CI, set the CI environment variable to &quot;true&quot;, or set &quot;confirmModulesPurge&quot; to &quot;false&quot;.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.0&#x27;
</pre>
