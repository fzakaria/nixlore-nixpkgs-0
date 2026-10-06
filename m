From: "Annoiiyed" <Annoiiyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openspec-reviewer: init at 1.0.1
Date: Tue, 06 Oct 2026 18:49:26 +0000
Message-ID: <570972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570972
X-GitHub-Login: Annoiiyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages OpenSpec Reviewer 1.0.1, a Rust CLI/TUI that reviews OpenSpec changes as semantic diffs rather than file diffs.

The package builds from the v1.0.1 GitHub tag, runs the upstream test suite with `gitMinimal`, verifies the installed version, and includes a `nix-update` update script.

Responsible person: Noï van Mondfrans.

Automation/AI disclosure: OpenAI Codex (GPT-5) assisted with drafting the package expression, commit messages, validation commands, and this PR description. The resulting changes were reviewed against the upstream release metadata and Nixpkgs conventions, formatted with `nixfmt`, built with Nix, exercised through the full upstream test suite, and smoke-tested via `openspec-reviewer --version`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570972
base-commit: a8f9880f109f811564a141aa1df973e7de78bfc2
