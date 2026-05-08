From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tor: 0.4.9.7 -> 0.4.9.8
Date: Fri, 08 May 2026 02:16:34 +0000
Message-ID: <517860.r4248972499@nixpkgs.nixlore.dev>
In-Reply-To: <517860@nixpkgs.nixlore.dev>
References: <517860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517860#pullrequestreview-4248972499
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested general usage on x86_64-linux and aarch64-linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517860`
Commit: `393714b181776a2e5f923750f91cd8022430d422`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist

  :white_check_mark: 14 packages built:

- bisq2
- briar-desktop
- carburetor
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- feather
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist

  :white_check_mark: 10 packages built:

- bisq2
- carburetor
- feather
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

---
onionshare failures are unrelated to Tor. That is because `valkey` (a dependency) is failing due to some (flaky?) test.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
