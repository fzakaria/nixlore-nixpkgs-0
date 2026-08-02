From: "EdamAme-x" <EdamAme-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pentect: init at 0.0.16
Date: Sun, 02 Aug 2026 08:53:24 +0000
Message-ID: <548362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548362
X-GitHub-Login: EdamAme-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Pentect 0.0.16, a local secret-masking boundary for AI agents.

Homepage: https://github.com/Akagumi-Inc/pentect

The package is built from the tagged source release with the Rust platform. It installs the `pentect` CLI and includes an install check for `pentect version`.

Validation performed locally:
- Parsed and evaluated the package expression with Nix.
- Prefetched and verified both the source and Cargo dependency hashes.
- Full compilation was delegated to Nixpkgs CI because the default OCR feature is expensive to compile; ofborg passed `pentect` on x86_64-linux and aarch64-linux.

Automation disclosure: OpenAI Codex (GPT-5) assisted with the package expression and PR text. I reviewed the resulting diff, package structure, fixed-output hashes, and evaluation output before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548362
base-commit: 0e1d383e111eed4816126120985184e345083238
