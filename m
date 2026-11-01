From: "tonyzedginidze" <tonyzedginidze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] librecalculator-bin: init at 0.1.0
Date: Sun, 01 Nov 2026 20:48:22 +0000
Message-ID: <581930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581930
X-GitHub-Login: tonyzedginidze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Libre Calculator 0.1.0 as `librecalculator-bin`, using the upstream Linux x64 DEB. The package verifies the pinned release hash, patches ELF library paths, wraps the app with GTK/WebKit dependencies, and installs its desktop entry and icons. It is a binary repackaging, explicitly marked with `binaryNativeCode` provenance. The upstream project is MIT licensed.

Homepage: https://librecalculator.com
Release: https://github.com/tonyzedginidze/librecalculator/releases/tag/v0.1.0
Validation: https://github.com/tonyzedginidze/librecalculator/actions/runs/41348995673

The package enables `strictDeps` and `__structuredAttrs`, as required for new packages by nixpkgs-vet. The updated package passed a fresh sandboxed build and desktop GUI launch test.

AI assistance: OpenAI Codex (GPT-6) prepared the package, validation workflow, and this description. The publisher reviewed and approved the prepared patch and PR description before submission. Both commits carry `Assisted-by: OpenAI Codex (GPT-6)` trailers. Tony Zedginidze is the proposed package maintainer.

## Things done

- [x] Fits CONTRIBUTING.md, pkgs/README.md and maintainers/README.md.
- [x] Follows the automation/AI policy. Publisher review completed before submission.
- Built on platform:
  - [x] x86_64-linux, with sandboxing enabled.
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic execution of the packaged desktop binary; calculator UI rendered and screenshot inspected.
  - [ ] Ran nixpkgs-review on this PR.
  - [ ] Package tests at passthru.tests.
  - [ ] NixOS tests.
  - [ ] Tests for core functions.
- Nixpkgs Release Notes
  - [ ] Package update: major or breaking change.
- NixOS Release Notes
  - [ ] Module addition.
  - [ ] Significant module update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581930
base-commit: a7345b9340353a0c9cc067c373108ccab0396c55
