From: "heldercorreia" <heldercorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] speedcrunch: 0.12-unstable-2024-12-02 -> 1.1.0
Date: Fri, 23 Oct 2026 19:28:42 +0000
Message-ID: <578008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578008
X-GitHub-Login: heldercorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)

Update SpeedCrunch from `0.12-unstable-2024-12-02` to `1.1.0`.

Switch the source from Bitbucket to the GitHub release tag and build from the repository root. Remove the obsolete Qt 6 patch, since upstream already addresses both changes. Add `qt6.qttools` to native build dependencies for LinguistTools and `lrelease`, while retaining it in build dependencies for QtHelp.

[Release notes](https://github.com/heldercorreia/speedcrunch/releases/tag/v1.1.0)

Verified the unpacked source hash and ran `git diff --check`. Package builds and runtime tests remain unverified because Nix is not installed in the development environment.

OpenAI Codex (gpt-6.1-sol) assisted with the package changes and this PR description. A custom Python implementation of Nix's NAR format calculated the source hash. The calculation was checked against a known nixpkgs source hash.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578008
base-commit: c5a1f3b918cc865372c220f02e40043dd3bffb9f
