From: "dcarrero" <dcarrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mboxshell: 1.2.0 -> 1.2.2
Date: Mon, 02 Nov 2026 19:26:31 +0000
Message-ID: <582366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582366
X-GitHub-Login: dcarrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintenance release of mboxshell (I am the upstream author and the package maintainer).

Changelog: https://github.com/dcarrero/mboxshell/blob/v1.2.2/CHANGELOG.md

- 1.2.1: the attachment paperclip only marks real attachments (index format v5, rebuilt automatically).
- 1.2.2: dependency security review (indicatif 0.18, crossterm 0.29; `cargo audit` clean apart from the unmaintained `bincode`), TUI CSV export no longer overwrites the previous one, private and bounded log file.

No packaging changes: only version, `hash` and `cargoHash`.

This PR was prepared with the help of an AI assistant (the commit carries an `Assisted-by:` trailer, as the policy requires); I reviewed the diff and the build myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582366
base-commit: 5bf1eaa7d9082b8c19bfa31832fbfe4a7bd75b01
