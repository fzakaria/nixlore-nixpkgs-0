From: "helsinki-Jo" <helsinki-Jo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexoptix-app: 5.48.0-latest -> 5.54.0-latest
Date: Thu, 13 Nov 2025 17:09:27 +0000
Message-ID: <461309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461309
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to [5.54.0-latest](https://www.flexoptix.net/en/flexoptix-app/?changelog=1):

Changelog
Version 5.54.0 (release date 05.11.2025)

    added full OTDR feature integration for FLEXBOX 5
    fixed an issue that could cause transceivers to auto-reconfigure unexpectedly
    improved clarity and accuracy of error messages related to patch management and OPM functionality

Version 5.53.0 (release date 22.10.2025)

    improved stability when unplugging a transceiver during reconfiguration (older Flexbox models only)
    fixed an issue affecting Bluetooth connectivity

Version 5.52.0 (release date 13.10.2025)

    fixed delay in discovering Flexboxes
    fixed properly closing the app
    improved error handling for Flexbox 5 USB and Bluetooth detection
    fixed a few minor bugs

Version 5.51.0 (release date 24.09.2025)

    display Flexbox 5 battery percentage
    change the Flexoptix app logo
    improve error messages
    fixed WLAN password visibility toggle
    fixed issue where app could get stuck in tray after partial update
    fixed null pointer exception in OPM when handling SFP28 modules
    fixed incorrect "Transceiver is not classified" message in OPM for classified OSFP transceivers

Version 5.50.1 (release date 28.08.2025)

    fixed reconfiguration loop on Flexbox 5 when using "Automatically reconfigure next transceiver" with certain compatibilities

Version 5.50.0 (release date 22.08.2025)

    fixed a bug that prevented FLEXOPTIX App from fully closing
    improved error tolerance for accessing USB or Bluetooth device
    fixed some minor bugs related to USB connection of Flexbox 5

Version 5.49.0 (release date 14.08.2025)

    fixed issue causing unexpected "Session expired" errors
    fixed display issue related to remaining patch information
    fixed connection timeout issues for regions with bad routing to our servers
    added emergency shutdown message for OPM
    preventing issues by not allowing multiple app instance to run simultaneously

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461309
base-commit: e086d0d7e80db2e7d9895d94bcaa68d0ae394b7d
