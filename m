From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.27.0 -> 2.28.2
Date: Fri, 14 Aug 2026 19:42:06 +0000
Message-ID: <552742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552742
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates ZenNotes Desktop from 2.27.0 to 2.28.2, superseding #552487 so nixpkgs tracks the latest release.

Release notes: https://github.com/ZenNotes/zennotes/releases/tag/v2.28.2

Notable changes include LaTeX completion, clickable frontmatter tags, Vim heading motions, safer atomic saves, Cloud conflict handling fixes, broader Linux Secret Service support, and several editor fixes.

The source and npm dependency hashes were reproduced from the `v2.28.2` source build. Verification on native `aarch64-linux`:

- `nix build --no-link -L --print-out-paths .#zennotes-desktop`
- The upstream production build and `verify-packaged-cli` check completed successfully.
- Evaluated package version `2.28.2`, main program `zennotes-desktop`, and confirmed the installed wrapper is executable.

Automation disclosure: this package update, hash calculation, build verification, commit, and PR text were prepared with OpenAI Codex (GPT-5). The PR is intentionally a draft pending the maintainer's manual review.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552742
base-commit: 7893eade257d5a89c5150e8b97e5dc2e2f8d0e74
