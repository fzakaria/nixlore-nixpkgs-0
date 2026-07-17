From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.click-log: migrate to pyproject
Date: Fri, 17 Jul 2026 09:58:24 +0000
Message-ID: <542889.c5001806862@nixpkgs.nixlore.dev>
In-Reply-To: <542889@nixpkgs.nixlore.dev>
References: <542889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542889#issuecomment-5001806862
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542889`
Commit: [`011ba9d548d41c33dcde6cbba6ba9f906362a3b6`](https://github.com/NixOS/nixpkgs/commit/011ba9d548d41c33dcde6cbba6ba9f906362a3b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/011ba9d548d41c33dcde6cbba6ba9f906362a3b6..pull/542889/head))
Merge: [`4fc20d9baee569cd7d5cbc1c03768017921f1fac`](https://github.com/NixOS/nixpkgs/commit/4fc20d9baee569cd7d5cbc1c03768017921f1fac)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29570915913/attempts/1

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python314Packages.bcg
- python314Packages.bch
- tests.home-assistant-components.analytics
- tests.home-assistant-components.backup
- tests.home-assistant-components.esphome
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.http
- tests.home-assistant-components.matter
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- zigpy-cli

  :white_check_mark: 27 packages built:

- dinghy (python314Packages.dinghy)
- gclient2nix
- home-assistant-cli
- khal
- mlarchive2maildir
- python313Packages.alphashape
- python313Packages.bcg
- python313Packages.bch
- python313Packages.bellows
- python313Packages.click-log
- python313Packages.crawl4ai
- python313Packages.dinghy
- python313Packages.universal-silabs-flasher
- python313Packages.vdirsyncer
- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.alphashape
- python314Packages.bellows
- python314Packages.click-log
- python314Packages.crawl4ai
- python314Packages.universal-silabs-flasher
- python314Packages.vdirsyncer
- python314Packages.zha
- python314Packages.zha-quirks
- scriv
- todoman
- vdirsyncer

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- python313Packages.alphashape
- python313Packages.bcg
- python313Packages.bch
- python313Packages.crawl4ai
- python314Packages.alphashape
- python314Packages.bcg
- python314Packages.bch
- python314Packages.crawl4ai
- tests.home-assistant-components.analytics
- tests.home-assistant-components.backup
- tests.home-assistant-components.esphome
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.http
- tests.home-assistant-components.matter
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- zigpy-cli

  :white_check_mark: 21 packages built:

- dinghy (python314Packages.dinghy)
- gclient2nix
- home-assistant-cli
- khal
- mlarchive2maildir
- python313Packages.bellows
- python313Packages.click-log
- python313Packages.dinghy
- python313Packages.universal-silabs-flasher
- python313Packages.vdirsyncer
- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.bellows
- python314Packages.click-log
- python314Packages.universal-silabs-flasher
- python314Packages.vdirsyncer
- python314Packages.zha
- python314Packages.zha-quirks
- scriv
- todoman
- vdirsyncer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.alphashape
- python314Packages.alphashape

  :white_check_mark: 13 packages built:

- dinghy (python314Packages.dinghy)
- gclient2nix
- home-assistant-cli
- khal
- mlarchive2maildir
- python313Packages.click-log
- python313Packages.dinghy
- python313Packages.vdirsyncer
- python314Packages.click-log
- python314Packages.vdirsyncer
- scriv
- todoman
- vdirsyncer
