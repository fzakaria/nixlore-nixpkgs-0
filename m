From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] lnd: 0.20.1-beta -> 0.20.5-beta
Date: Sat, 24 Oct 2026 22:43:12 +0000
Message-ID: <578551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578551
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 26.05 release still packages LND 0.20.1-beta, missing fixes from the maintained 0.20 release line. Update to 0.20.5-beta to include fixes for daemon panics, peer-controlled resource exhaustion, stuck HTLCs, unnecessary force closes, and wallet funding deadlocks.

This PR targets `release-26.05`. `master` already packages LND 0.21.4-beta, so the stable release needs a separate update within the 0.20 line.

Release notes: [0.20.2](https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.2.md), [0.20.3](https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.3.md), [0.20.4](https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.4.md), [0.20.5](https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.5.md).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578551
base-commit: 1690094cbf91937306af15d04c45d0720bcbb419
