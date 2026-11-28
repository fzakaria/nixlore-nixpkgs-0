From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Sat, 28 Nov 2026 19:22:16 +0000
Message-ID: <594681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the nixpkgs side:
- using the feature flag to disable tests that don't work on Darwin
- disabled tests that require network access
- added dependencies which are now unbundled by default
- added myself as maintainer

On the upstream side:
- https://github.com/tola-rs/tola-ssg/releases#release-v0.8.3
- https://github.com/tola-rs/tola-ssg/releases#release-v0.8.2

Of notable interest, Tola now supports proper dependency injection through nix by having an option that enables process files behind symlinks.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].  *Disclaimer*: no AI was used in any way to make this PR.
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594681
base-commit: 6994039c4e9ae58f6c0b8b5008c110f7d827280a
