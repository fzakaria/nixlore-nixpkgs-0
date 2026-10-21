From: "8Vinso8" <8Vinso8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] boxflat: 1.35.5 -> 1.37.1; python3Packages.trayer: init at 0.1.1
Date: Wed, 21 Oct 2026 23:01:31 +0000
Message-ID: <577096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577096
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `maintainers`: add `vinso`
- `python3Packages.trayer`: init at 0.1.1 (new dependency for boxflat, homepage: https://github.com/Enne2/trayer)
- `boxflat`: 1.35.5 -> 1.37.1
  - Changelog: https://github.com/Lawstorant/boxflat/releases/tag/v1.37.1
  - Add new dependencies: `dbus-python` and `trayer`
  - Wrap entrypoint in `def main():` for `console_scripts` to work properly (submitted upstream: https://github.com/Lawstorant/boxflat/pull/182)
  - Fix udev warning appearing when rules already exist (submitted upstream: https://github.com/Lawstorant/boxflat/pull/181)
  - Add `vinso` as co-maintainer

cc existing maintainer: @DaRacci

*Assisted by Antigravity (Gemini 3.8 Flash), manually reviewed and tested with Moza R5 wheelbase.*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577096
base-commit: 543f711a8f540839af214fcdd30fa9aec23d7459
