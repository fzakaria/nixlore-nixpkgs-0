From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 19:08:51 +0000
Message-ID: <426763.c3114574391@nixpkgs.nixlore.dev>
In-Reply-To: <426763@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#issuecomment-3114574391
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426763`
Commit: `a3947d986ff778c6aa9f55ee9cbba33ce5019c6b`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 61 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nixpkgs-manual
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-darwin`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-24T18:44:30.596682Z  INFO rqbit: starting HTTP API at http://127.0.0.1:54840
2025-07-24T18:44:30.896173Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-24T18:44:30.896204Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-24T18:44:30.896712Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-24T18:44:31.598567Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 24, dead: 9, known: 35}
2025-07-24T18:44:32.600022Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 22, dead: 12, known: 36}
2025-07-24T18:44:34.465912Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 3, queued: 0, dead: 34, known: 37}
2025-07-24T18:44:35.466597Z  INFO rqbit: [0]: 4.32% (2.31Mi / 53.47Mi), ↓0.05 MiB/s, ↑0.00 MiB/s (0), ETA: 1137.965s, {live: 3, queued: 12, dead: 34, known: 49}
2025-07-24T18:44:36.467897Z  INFO rqbit: [0]: 9.70% (5.18Mi / 53.47Mi), ↓0.65 MiB/s, ↑0.00 MiB/s (0), ETA: 77.339s, {live: 3, queued: 20, dead: 35, known: 58}
2025-07-24T18:44:37.468741Z  INFO rqbit: [0]: 9.70% (5.18Mi / 53.47Mi), ↓1.04 MiB/s, ↑0.00 MiB/s (0), ETA: 46.305s, {live: 4, queued: 12, dead: 44, known: 60}
2025-07-24T18:44:38.470065Z  INFO rqbit: [0]: 12.74% (6.81Mi / 53.47Mi), ↓1.12 MiB/s, ↑0.00 MiB/s (0), ETA: 42.746s, {live: 5, queued: 5, dead: 51, known: 61}
2025-07-24T18:44:39.470393Z  INFO rqbit: [0]: 21.04% (11.25Mi / 53.47Mi), ↓1.75 MiB/s, ↑0.00 MiB/s (0), ETA: 25.492s, {live: 5, queued: 8, dead: 48, known: 61}
2025-07-24T18:44:40.472037Z  INFO rqbit: [0]: 30.39% (16.25Mi / 53.47Mi), ↓2.72 MiB/s, ↑0.00 MiB/s (0), ETA: 14.578s, {live: 5, queued: 6, dead: 50, known: 61}
2025-07-24T18:44:41.472278Z  INFO rqbit: [0]: 36.47% (19.50Mi / 53.47Mi), ↓2.70 MiB/s, ↑0.00 MiB/s (0), ETA: 13.663s, {live: 5, queued: 3, dead: 53, known: 61}
2025-07-24T18:44:42.474025Z  INFO rqbit: [0]: 45.47% (24.31Mi / 53.47Mi), ↓3.31 MiB/s, ↑0.00 MiB/s (0), ETA: 9.606s, {live: 5, queued: 3, dead: 53, known: 61}
2025-07-24T18:44:43.474969Z  INFO rqbit: [0]: 49.67% (26.56Mi / 53.47Mi), ↓3.87 MiB/s, ↑0.00 MiB/s (0), ETA: 7.372s, {live: 5, queued: 10, dead: 46, known: 61}
2025-07-24T18:44:44.475241Z  INFO rqbit: [0]: 79.95% (42.75Mi / 53.47Mi), ↓4.21 MiB/s, ↑0.00 MiB/s (0), ETA: 5.628s, {live: 6, queued: 13, dead: 42, known: 61}
2025-07-24T18:44:45.476395Z  INFO rqbit: [0]: 99.65% (53.28Mi / 53.47Mi), ↓7.71 MiB/s, ↑0.00 MiB/s (0), ETA: 462ms, {live: 6, queued: 7, dead: 48, known: 61}
2025-07-24T18:44:45.945746Z  INFO torrent{id=0}:manage_peer{peer="86.22.197.178:6881"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-24T18:44:45.945797Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-24T18:44:28.943468Z  INFO rqbit: increased open file limit limit=1048576
2025-07-24T18:44:28.946350Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:65391/: error sending request
2025-07-24T18:44:28.947399Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-07-24T18:44:28.947486Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:59833
2025-07-24T18:44:28.947497Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d6065af79d3f6351e870e7c66
2025-07-24T18:44:28.948439Z  INFO rqbit: starting HTTP API at http://127.0.0.1:65391
2025-07-24T18:44:29.522876Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-24T18:44:29.522942Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-24T18:44:29.950315Z  INFO rqbit: [0] initializing 0.00%
2025-07-24T18:44:30.039755Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-24T18:44:31.040027Z  INFO rqbit: [0]: 19.40% (10.37Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 5, queued: 19, dead: 8, known: 32}
2025-07-24T18:44:32.041738Z  INFO rqbit: [0]: 53.30% (28.50Mi / 53.47Mi), ↓10.44 MiB/s, ↑0.00 MiB/s (0), ETA: 4.128s, {live: 5, queued: 22, dead: 9, known: 36}
2025-07-24T18:44:33.042176Z  INFO rqbit: [0]: 90.42% (48.34Mi / 53.47Mi), ↓14.28 MiB/s, ↑0.00 MiB/s (0), ETA: 1.748s, {live: 5, queued: 3, dead: 28, known: 36}
2025-07-24T18:44:33.863134Z  INFO torrent{id=0}:manage_peer{peer="98.15.176.57:58899"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-24T18:44:33.863819Z  INFO rqbit: All downloads completed, exiting</pre>
