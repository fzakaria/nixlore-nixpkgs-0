From: "vadim-su" <vadim-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mojo: init at 1.0.0b2.dev2026052421
Date: Mon, 25 May 2026 02:30:45 +0000
Message-ID: <523845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523845
X-GitHub-Login: vadim-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Mojo, Modular's programming language for AI developers.

This package installs the upstream Linux x86_64 Python wheels, wraps the Mojo compiler/tooling with the required Modular environment variables, and runs an install check that verifies `mojo --version`, executes a small Mojo program, and checks `mojo-lldb --version`.

Homepage: https://mojolang.org
Changelog: https://docs.modular.com/mojo/changelog/

Disclosure: this PR summary was drafted with help from Codex using GPT-5.5 and manually reviewed before submission.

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
- [x] Follows [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523845
base-commit: 0191921823ee9a84b14cf8a52f18faedd94918cc
