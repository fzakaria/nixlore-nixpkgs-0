From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: 4.3.160 -> 4.3.176
Date: Mon, 12 Oct 2026 09:02:13 +0000
Message-ID: <573116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573116
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Beeper from 4.3.160 to 4.3.176 and refresh the source hashes for all three supported platforms.

[Upstream changelog](https://www.beeper.com/changelog/desktop/4.3.176).

Validation:

- Built on x86_64-linux against base commit `65bec6198184ee1eeacb61c0b08166bff54e8a1a`; the existing Linux integration and updater patches apply successfully.
- `nixpkgs-review pr 573116 --checkout commit --package beeper --no-shell --print-result` passed on x86_64-linux at commit `f654517e5ca8fd2f062c67e08bf9b03c19a1394f` (1 package built).
- Launched the packaged `beeper` executable with a fresh profile and private D-Bus session under Xvfb; visually confirmed that the sign-in screen renders. Account sign-in and messaging were not tested.
- All three platform downloads were fetched and hashed; the Apple Silicon bundle reports version 4.3.176. ARM Linux and macOS builds have not been run.

The remaining test/release-note boxes are not applicable: Beeper declares no `passthru.tests`, no dedicated Beeper NixOS test was found, this change does not touch core functions or NixOS modules, and upstream documents no breaking change requiring release notes.

Prepared and tested with OpenAI Codex (GPT-6).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573116
base-commit: 65bec6198184ee1eeacb61c0b08166bff54e8a1a
