From: "ercao" <ercao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-pins: init at 0.1.0
Date: Sat, 03 Oct 2026 13:27:55 +0000
Message-ID: <569800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569800
X-GitHub-Login: ercao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [nix-pins](https://github.com/ercao/nix-pins), a CLI for locking source and dependency hashes for Nix packages, at version 0.1.0.

The package builds the upstream `v0.1.0` tag, installs its bundled Nix evaluator, and wraps the CLI with Bash, Git, and Nix on PATH. A separate commit adds the `ercao` maintainer entry.

## Validation

- CI-pinned treefmt checks passed for both changed files.
- CI-pinned nixpkgs-vet passed against the base commit.
- Evaluation with aliases disabled and metadata checks enabled passed on `aarch64-darwin`, `aarch64-linux`, and `x86_64-linux`.
- Builds on `aarch64-darwin` and `aarch64-linux` passed their build-time test suites and the installed binary's version check (`nix-pins 0.1.0`). The package skips two network-dependent probes; five upstream tests remain ignored.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Automation disclosure: this PR description was prepared with OpenAI Codex (GPT-6). Codex also ran the local validation and added the standard `__structuredAttrs = true;` declaration.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569800
base-commit: ad70d223e208533b7ee8cc8e336a34aad134ab19
