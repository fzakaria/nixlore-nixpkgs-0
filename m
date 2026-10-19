From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] fluidsynth: 2.5.6 -> 2.6.3, modernize, enable tests
Date: Mon, 19 Oct 2026 22:46:01 +0000
Message-ID: <576152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576152
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.3
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.2
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.1
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.0
https://github.com/FluidSynth/fluidsynth/releases/tag/v2.5.7

Diff: https://github.com/FluidSynth/fluidsynth/compare/v2.5.6...v2.6.3

Supersedes #548688

Closes https://github.com/NixOS/nixpkgs/issues/575913

- Bump to 2.6.3
- Modernize, format with `pedantix`
- Enable tests
- Add update script
- Add PipeWire, LADSPA, D-Bus and systemd (`sd_notify` in server mode) support
- Set every optional feature explicitly
- Drop the ~450 MB manual regression test data
- Add me to maintainers

If dbus shouldn't be here, please let me know.

# LLM Disclosure

I used Claude Code to generate an update script for the signalsmith plugins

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576152
base-commit: f42909034539e9abc43d72b127b2e9cb07aea71a
