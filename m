From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 18:49:13 +0000
Message-ID: <426763.c3114504705@nixpkgs.nixlore.dev>
In-Reply-To: <426763@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#issuecomment-3114504705
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426763`
Commit: `a3947d986ff778c6aa9f55ee9cbba33ce5019c6b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 64 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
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
- mlv-app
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
- outline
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

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-07-24T18:42:19.690548Z  INFO rqbit: increased open file limit limit=1048576
2025-07-24T18:42:19.718075Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:53417/: error sending request
2025-07-24T18:42:19.718164Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-07-24T18:42:19.718192Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:36798
2025-07-24T18:42:19.718198Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db4b3bc4c0adec7bb5bbfda72
2025-07-24T18:42:19.737774Z  INFO rqbit: starting HTTP API at http://127.0.0.1:53417
2025-07-24T18:42:19.861181Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-07-24T18:42:19.861200Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-07-24T18:42:19.861671Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-07-24T18:42:20.738055Z  INFO rqbit: [0]: 10.17% (5.43Mi / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 5, queued: 24, dead: 4, known: 33}
2025-07-24T18:42:21.739690Z  INFO rqbit: [0]: 44.77% (23.93Mi / 53.47Mi), ↓7.73 MiB/s, ↑0.00 MiB/s (0), ETA: 5.921s, {live: 6, queued: 23, dead: 5, known: 34}
2025-07-24T18:42:22.740682Z  INFO rqbit: [0]: 77.02% (41.18Mi / 53.47Mi), ↓13.03 MiB/s, ↑0.00 MiB/s (0), ETA: 2.108s, {live: 5, queued: 3, dead: 29, known: 37}
2025-07-24T18:42:23.742045Z  INFO rqbit: [0]: 95.32% (50.97Mi / 53.47Mi), ↓14.53 MiB/s, ↑0.00 MiB/s (0), ETA: 690ms, {live: 6, queued: 12, dead: 30, known: 48}
2025-07-24T18:42:24.744237Z  INFO rqbit: [0]: 99.65% (53.28Mi / 53.47Mi), ↓13.08 MiB/s, ↑0.00 MiB/s (0), ETA: 157ms, {live: 6, queued: 22, dead: 32, known: 60}
2025-07-24T18:42:24.853672Z  INFO torrent{id=0}:manage_peer{peer="80.95.89.19:52000"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-24T18:42:24.858453Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-07-24T18:42:32.722154Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 3, dead: 54, known: 58}
2025-07-24T18:42:33.722966Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 7, dead: 50, known: 58}
2025-07-24T18:42:34.724448Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 1, queued: 11, dead: 46, known: 58}
2025-07-24T18:42:35.733379Z  INFO rqbit: [0]: 3.39% (1.81Mi / 53.47Mi), ↓0.01 MiB/s, ↑0.00 MiB/s (0), ETA: 8570.92s, {live: 2, queued: 11, dead: 45, known: 58}
2025-07-24T18:42:36.734234Z  INFO rqbit: [0]: 8.77% (4.68Mi / 53.47Mi), ↓0.59 MiB/s, ↑0.00 MiB/s (0), ETA: 85.784s, {live: 2, queued: 13, dead: 43, known: 58}
2025-07-24T18:42:37.735337Z  INFO rqbit: [0]: 12.39% (6.62Mi / 53.47Mi), ↓1.11 MiB/s, ↑0.00 MiB/s (0), ETA: 43.334s, {live: 2, queued: 11, dead: 45, known: 58}
2025-07-24T18:42:38.736483Z  INFO rqbit: [0]: 17.53% (9.37Mi / 53.47Mi), ↓1.33 MiB/s, ↑0.00 MiB/s (0), ETA: 35.191s, {live: 2, queued: 7, dead: 49, known: 58}
2025-07-24T18:42:39.736850Z  INFO rqbit: [0]: 22.67% (12.12Mi / 53.47Mi), ↓2.00 MiB/s, ↑0.00 MiB/s (0), ETA: 21.686s, {live: 2, queued: 5, dead: 51, known: 58}
2025-07-24T18:42:40.738319Z  INFO rqbit: [0]: 27.47% (14.68Mi / 53.47Mi), ↓2.42 MiB/s, ↑0.00 MiB/s (0), ETA: 17.069s, {live: 2, queued: 5, dead: 51, known: 58}
2025-07-24T18:42:41.739485Z  INFO rqbit: [0]: 32.61% (17.43Mi / 53.47Mi), ↓2.48 MiB/s, ↑0.00 MiB/s (0), ETA: 15.411s, {live: 3, queued: 5, dead: 50, known: 58}
2025-07-24T18:42:42.740809Z  INFO rqbit: [0]: 38.69% (20.68Mi / 53.47Mi), ↓2.45 MiB/s, ↑0.00 MiB/s (0), ETA: 14.564s, {live: 4, queued: 3, dead: 51, known: 58}
2025-07-24T18:42:43.742013Z  INFO rqbit: [0]: 44.88% (24.00Mi / 53.47Mi), ↓2.89 MiB/s, ↑0.00 MiB/s (0), ETA: 11.184s, {live: 4, queued: 2, dead: 52, known: 58}
2025-07-24T18:42:44.743289Z  INFO rqbit: [0]: 53.06% (28.37Mi / 53.47Mi), ↓2.92 MiB/s, ↑0.00 MiB/s (0), ETA: 9.867s, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:45.743898Z  INFO rqbit: [0]: 64.75% (34.62Mi / 53.47Mi), ↓3.78 MiB/s, ↑0.00 MiB/s (0), ETA: 5.924s, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:46.745005Z  INFO rqbit: [0]: 72.47% (38.75Mi / 53.47Mi), ↓4.17 MiB/s, ↑0.00 MiB/s (0), ETA: 4.146s, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:47.753776Z  INFO rqbit: [0]: 81.23% (43.43Mi / 53.47Mi), ↓4.61 MiB/s, ↑0.00 MiB/s (0), ETA: 2.745s, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:48.755515Z  INFO rqbit: [0]: 91.28% (48.81Mi / 53.47Mi), ↓4.87 MiB/s, ↑0.00 MiB/s (0), ETA: 1.65s, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:49.756474Z  INFO rqbit: [0]: 98.88% (52.87Mi / 53.47Mi), ↓5.01 MiB/s, ↑0.00 MiB/s (0), ETA: 743ms, {live: 4, queued: 0, dead: 54, known: 58}
2025-07-24T18:42:50.005785Z  INFO torrent{id=0}:manage_peer{peer="80.95.89.19:52000"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-07-24T18:42:50.017984Z  INFO rqbit: All downloads completed, exiting</pre>
