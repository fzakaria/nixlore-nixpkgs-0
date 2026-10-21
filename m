From: "rugbedbugg" <rugbedbugg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ly-lock: init at 0.1.1; nixos/ly-lock: init module
Date: Wed, 21 Oct 2026 17:14:30 +0000
Message-ID: <576925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576925
X-GitHub-Login: rugbedbugg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ly-lock is a Wayland lock screen that draws the [ly](https://codeberg.org/fairyglade/ly) display manager's login screen. It reads ly's own `config.ini`, so the lock screen matches the login screen. Homepage: https://github.com/rugbedbugg/ly-lock

It also adds `programs.ly-lock`, a NixOS module that installs ly-lock and the PAM service it needs to unlock the session, with a release note.

## Automation disclosure

The package expression, the NixOS module, the release note, the commit messages and this description were drafted with Claude Code (Claude Opus 5.5). All three commits carry an `Assisted-by:` trailer. I reviewed them before marking this ready. ly-lock itself was also developed with Claude Code.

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
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576925
base-commit: e20fba977a111e9d3f23b1bab075b752808a0c3a
