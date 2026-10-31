From: "AlphaJack" <AlphaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rusticlone: init at 2.0.4
Date: Sat, 31 Oct 2026 13:26:08 +0000
Message-ID: <581405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581405
X-GitHub-Login: AlphaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Rusticlone](https://github.com/AlphaJack/rusticlone): scheduled 3-2-1-1-0 backups built on [rustic](https://rustic.cli.rs/) profiles. It backs up to one repository, copies snapshots to others, prunes them on a schedule and notifies only on issues. It has a CLI, a web UI and a tray icon.

- Built with the `desktop` feature only: the default `self-update` feature would replace the binary in the store
- Wrapped with `rustic` on `PATH`, which Rusticlone runs, and `rclone`, which rustic runs for `rclone:` repositories
- On Linux, installs the systemd system and user units, the desktop entry and the icon
- I am the upstream author, and add myself as maintainer

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581405
base-commit: 0f88a264edb12dab04a13ffae6c299297461f622
