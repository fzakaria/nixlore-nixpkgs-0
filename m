From: "chuckorde" <chuckorde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:39:13 +0000
Message-ID: <451163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163
X-GitHub-Login: chuckorde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package introduces `specify-cli`, the command-line interface tool that is part of the GitHub Spec Kit for Spec-Driven Development (SDD).

The tool is used to bootstrap new projects, generate specifications, and create technical plans for workflows involving AI coding agents (such as GitHub Copilot and Gemini).

The package is built as a Python application and includes necessary dependencies like `typer` and `httpx`.

Maintainer: @chuckorde

## Things done

- Built on platform:
  - [x] x86_64-linux  <-- Check this if you built it on a standard Linux machine
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. <-- **Check this.** You ran `./result/bin/specify --help`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. <-- **Check this.** By following the `by-name` structure, using `meta.json`, and having a clean commit, you meet the conventions.

### Additional Testing Information

* The derivation includes `pythonImportsCheck = [ "specify_cli" ];` which passed successfully.
* I manually confirmed the binary runs by executing `./result/bin/specify --help`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451163
base-commit: 1217efd7bb2d5dfde881a15bacf46b2f9ddddf7e
