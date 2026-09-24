From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timekpr: add libayatana-appindicator to buildInputs
Date: Thu, 24 Sep 2026 02:33:14 +0000
Message-ID: <566381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566381
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the status icon for timekpr by adding the Ayatana AppIndicator runtime dependency.

Automation disclosure: this contribution and PR description were backported by GitHub Copilot (Auto) from manual changes in my personal private code base.

## Things done

Added `libayatana-appindicator` to `buildInputs`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS test] `nixosTests.timekpr` in [nixos/tests/timekpr.nix]. Not run locally; relies on CI.
  - [ ] [Package tests] at `passthru.tests` (none defined for this package).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality (not applicable).
- [x] Ran `nixpkgs-review` on this PR. It evaluated and built 1 package successfully on x86_64-linux: `timekpr`.
- [x] Tested execution of all binary files in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking (not applicable).
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module (not applicable).
  - [ ] Module update: when the change is significant (not applicable).
- [x] Meets [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy], including the required `Assisted-by:` commit trailer and separate PR disclosure.

[NixOS test]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566381
base-commit: 7d41ff24d1f1427207cd586859d0209b5d0ab78d
