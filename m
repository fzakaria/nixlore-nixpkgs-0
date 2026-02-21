From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 13:16:57 +0000
Message-ID: <492615.c3938765542@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#issuecomment-3938765542
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Software Versions:
  Heroic: 2.20.0 Punk 02 - Pythagoras
  Legendary: 0.20.41 Freeman Pontifex (Heroic)
  gogdl: 1.2.1
  comet: comet 0.2.0
  Nile: 1.1.2 Will A. Zeppeli
```
Games across all storefronts downloading/installing/playing as expected. The only thing catching my eye is this message in the log. Current package does it too, so not a regression.

```
(07:11:42) [INFO]:    [Connection]:      Connectivity: check-online
(07:11:42) [INFO]:    [Connection]:      Pinging external endpoints
(07:11:42) [INFO]:    [Gog]:             Checking for existing gog manifests
(07:11:42) [INFO]:    [Nile]:            Refreshing library...
(07:11:42) [INFO]:    [Nile]:            Refreshing Amazon Games...
(07:11:42) [WARNING]: [Zoom]:            App offline, cannot verify Zoom login status
(07:11:42) [INFO]:    [Nile]:            Running command: NILE_CONFIG_PATH=/home/keenan/.config/heroic/nile_config /nix/store/nni30lkqlx8b2v5b6jbh85rd8fccynqi-heroic-unwrapped-2.20.0/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/nile library sync
(07:11:42) [INFO]:    [Nile]:            Game list updated, got 210 games
(07:11:42) [WARNING]: [Zoom]:            App offline, unable to refresh Zoom library
(node:171715) [DEP0180] DeprecationWarning: fs.Stats constructor is deprecated.
(Use `electron --trace-deprecation ...` to show where the warning was created)
(07:11:43) [WARNING]: [Backend]:         Failed to register protocol with OS.
```
