From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 11.13.1 -> 11.15.0
Date: Sun, 19 Jul 2026 20:07:15 +0000
Message-ID: <543294.c5017199749@nixpkgs.nixlore.dev>
In-Reply-To: <543294@nixpkgs.nixlore.dev>
References: <543294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543294#issuecomment-5017199749
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543294`
Commit: `4c06da3cb826720116e4cd82cf9e8b4e02441246`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rustfs

  :white_check_mark: 60 packages built:

- ansible-language-server
- astro-language-server
- authelia
- autobrr
- backrest
- chiri
- deadlock-mod-manager
- element-desktop
- element-web (element-web-unwrapped)
- emmet-language-server
- folo
- gitea
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.weather-forecast-card
- immich
- immich-cli
- it-tools
- kulala-fmt
- lemmy-ui
- lessc
- matrix-authentication-service
- misskey
- murmure
- nezha
- nezha-theme-user
- openlist
- openspec
- papra
- pear-desktop
- pgrok
- pnpm
- prometheus
- qui
- readest
- rmfakecloud
- siyuan
- sketchybar-app-font
- sone
- sparkle
- styx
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
- tranquil-pds-frontend
- vimPlugins.nvim-vtsls
- vtsls
- vue-language-server
- woodpecker-server
- wox
- your_spotify
- zulip

---

rustfs
<pre>test storage::timeout_wrapper::tests::test_should_timeout ... ok
test storage::timeout_wrapper::tests::test_timeout_wrapper_disabled ... ok

failures:

---- storage::concurrent_get_object_test::tests::test_concurrent_request_tracking stdout ----

thread &#x27;storage::concurrent_get_object_test::tests::test_concurrent_request_tracking&#x27; (24229) panicked at rustfs/src/storage/concurrent_get_object_test.rs:44:9:
assertion `left == right` failed
  left: 2
 right: 3
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    storage::concurrent_get_object_test::tests::test_concurrent_request_tracking

test result: FAILED. 2250 passed; 1 failed; 51 ignored; 0 measured; 8 filtered out; finished in 2.58s

error: test failed, to rerun pass `-p rustfs --lib`</pre>

`rustfs` failure is unrelated, I could reproduce it with `--rebuild` on master.
