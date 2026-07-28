From: "paveg" <paveg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aqua: init at 2.62.2
Date: Tue, 28 Jul 2026 04:24:13 +0000
Message-ID: <546548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Aqua](https://github.com/aquaproj/aqua), a declarative CLI version manager, at version 2.62.2.

The package is built from source with Go, installs Bash/Zsh/Fish completions, verifies the installed version via `versionCheckHook`, and includes a stable-release update script. The check phase is scoped to `cmd/aqua` by `subPackages`, so the network-dependent tests elsewhere in the tree are not run.

Note: #514644 also adds `paveg` to the maintainer list. If that PR merges first, this branch will be rebased to drop the duplicate maintainer commit.

Automation disclosure: This package definition and PR draft were prepared with OpenAI Codex (GPT-5); review follow-ups were applied with Claude Code. Source and vendor hashes were determined with Nix tooling, and the package was built and smoke-tested locally. A human reviews all changes before they are pushed.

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

Assisted-by: OpenAI Codex (GPT-5)
Assisted-by: Claude Code (Claude Fable 5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546548
base-commit: 1559d3daa3ecc813a650b79375ea61b6741b8746
