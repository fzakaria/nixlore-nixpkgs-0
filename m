From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.zha-quirks: 1.1.1 -> 1.2.0
Date: Wed, 29 Apr 2026 15:51:56 +0000
Message-ID: <514763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514763
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trivial version bump.

Diff: https://github.com/zigpy/zha-device-handlers/compare/1.1.1...1.2.0
Changelog: https://github.com/zigpy/zha-device-handlers/releases/tag/1.2.0

Resolves #514757.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at \`passthru.tests\`. (4753 upstream pytest tests pass during build.)
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran \`nixpkgs-review\` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\` (library package — \`pythonImportsCheck\` passes).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

## Automation/AI disclosure

In line with the proposed [Automation/AI policy in #514587](https://github.com/NixOS/nixpkgs/pull/514587):

- This trivial version + hash bump was produced with the assistance of an LLM-based AI tool (Claude, model \`claude-opus-4-7\`) running \`nix-update python3Packages.zha-quirks --version 1.2.0 --commit\`.
- I (the human author, @typedrat) reviewed the diff, verified the upstream tag exists, ran \`nix-build -A python3Packages.zha-quirks\` locally on x86_64-linux, and confirmed the upstream test suite passes before submission.
- The commit carries an \`Assisted-by:\` trailer as suggested by the proposed policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514763
base-commit: a9ade7fa99e4d4f722da4b16e73771180ee8fa1a
