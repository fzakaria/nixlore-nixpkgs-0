From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor: 0.4.8.21 -> 0.4.8.22
Date: Wed, 28 Jan 2026 19:35:46 +0000
Message-ID: <484829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484829
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.8.22/ReleaseNotes

This release contains one security fix, which has a corresponding low severity TROVE entry: https://gitlab.torproject.org/tpo/core/team/-/wikis/NetworkTeam/TROVE.

Tested by:
- Operating a relay (aarch64-linux)
- Basic usage via `torsocks` and `curl` to access clearnet sites and onion services (x86_64-linux)
- Using Tor Browser with `tor` as a standalone proxy (command: `TOR_PROVIDER=none TOR_SOCKS_PORT=9050 tor-browser`) (x86_64-linux)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484829`
Commit: `3696d101eb7ee5588f14c5c6654c4d06c2d50453`

### `x86_64-linux`

  :white_check_mark: 18 packages built:

- bisq2
- briar-desktop
- carburetor
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- feather
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

### `aarch64-linux`

  :white_check_mark: 14 packages built:

- bisq2
- carburetor
- feather
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484829
base-commit: 938aa333a3a35df2e8470404606cd925809bbd7b
