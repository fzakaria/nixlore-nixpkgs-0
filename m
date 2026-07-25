From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 11.16.0 -> 11.17.0
Date: Sat, 25 Jul 2026 12:01:42 +0000
Message-ID: <545526.c5078407972@nixpkgs.nixlore.dev>
In-Reply-To: <545526@nixpkgs.nixlore.dev>
References: <545526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545526#issuecomment-5078407972
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545526`
Commit: `eee706d3b9baa38dfc74fef669fd3e4035032b3a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rustfs

  :white_check_mark: 69 packages built:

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
- signal-desktop
- siyuan
- sketchybar-app-font
- sone
- sparkle
- stylelint-lsp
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
- tinyauth
- tranquil-pds-frontend
- vesktop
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

thread &#x27;storage::concurrent_get_object_test::tests::test_concurrent_request_tracking&#x27; (23751) panicked at rustfs/src/storage/concurrent_get_object_test.rs:44:9:
assertion `left == right` failed
  left: 2
 right: 3
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    storage::concurrent_get_object_test::tests::test_concurrent_request_tracking

test result: FAILED. 2295 passed; 1 failed; 52 ignored; 0 measured; 8 filtered out; finished in 2.66s

error: test failed, to rerun pass `-p rustfs --lib`</pre>
