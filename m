From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sun, 15 Mar 2026 21:41:46 +0000
Message-ID: <463720.c4063953448@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-4063953448
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone try to run `nixpkgs-review` on this? Not sure if something broke or if my pc is not powerful enough to compile firefox:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463720`
Commit: `609366b49038c3170fd1467964458581c02c5ecf`

---
### `x86_64-linux`

  :x: 29 packages failed to build:

- adoptopenjdk-icedtea-web
- eyewitness
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-esr-unwrapped (firefox-esr-140-unwrapped)
- firefox-esr-unwrapped.debug (firefox-esr-140-unwrapped.debug)
- firefox-esr-unwrapped.symbols (firefox-esr-140-unwrapped.symbols)
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- librewolf-unwrapped
- librewolf-unwrapped.debug
- python313Packages.helium
- python313Packages.helium.dist
- python314Packages.helium
- python314Packages.helium.dist
- sitespeed-io
- thunderbird-140-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-140, thunderbirdPackages.thunderbird-esr)
- thunderbird-140-unwrapped.debug (thunderbird-esr-unwrapped.debug, thunderbirdPackages.thunderbird-140.debug, thunderbirdPackages.thunderbird-esr.debug)
- thunderbird-140-unwrapped.symbols (thunderbird-esr-unwrapped.symbols, thunderbirdPackages.thunderbird-140.symbols, thunderbirdPackages.thunderbird-esr.symbols)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- zotero

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
WARNING: Some logs were not included in this report: there were too many.
