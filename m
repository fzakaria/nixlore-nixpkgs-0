From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] once: init at 0.4.0
Date: Sun, 23 Aug 2026 22:49:52 +0000
Message-ID: <555883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555883
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Once](https://github.com/closure-labs/once), an experimental CLI that recognizes accepted Nix 2.35+ build-trace realizations. The package uses the upstream v0.4.0 tag, runs the Rust test suite, verifies `once --version`, and includes an update script.

This draft also adds `declarative-dale` as the package maintainer.

## Automation/AI disclosure

OpenAI Codex using GPT-5 assisted with the package expression, commit message, and this PR summary. The same assistant ran `nixfmt`, derived both fixed-output hashes from Nix mismatch verification, built the package against the exact Nixpkgs master base, ran all 31 upstream Rust tests, and verified `once 0.4.0`. The commit includes the required `Assisted-by:` trailer. This remains a draft pending responsible human review.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the Automation/AI policy through commit and PR disclosure; human accountability review is pending while this PR is a draft.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555883
base-commit: 90fa521eab785af1d415160f7e241d3dca60ef1d
