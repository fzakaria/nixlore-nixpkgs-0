From: "HizKz" <HizKz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codex-history: init at 0.5.0
Date: Thu, 06 Aug 2026 13:50:17 +0000
Message-ID: <549884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549884
X-GitHub-Login: HizKz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [codex-history](https://github.com/HizKz/codex-history) 0.5.0, a Go TUI for browsing, searching, and resuming local Codex conversations through the Codex app-server protocol.

The package builds the `cmd/codex-history` subpackage, installs `codex` on the wrapped runtime `PATH`, checks the reported version during installation, and registers HizKz as maintainer.

## Validation

- `nix-build -A codex-history`
- `nix-build maintainers/scripts/build.nix --argstr maintainer HizKz`
- `nix-build ci -A nixpkgs-vet ...` (`Validated successfully`)
- `nixpkgs-review rev --branch b73c8df00162937c86088669324a949cf7f68169 HEAD`
- `./result/bin/codex-history --version`
- `./result/bin/codex-history --help`

## AI assistance disclosure

Prepared with assistance from OpenAI Codex (GPT-5). I reviewed the package definition, source and vendor hashes, commit diff, and validation results. The package commit also includes the required `Assisted-by` trailer. This PR remains a draft pending final human review.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549884
base-commit: 62fcafec2b30e911295150a2242c767f83d698d8
