From: "tiagohierath" <tiagohierath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pictogrep: init at 0.4.2
Date: Wed, 12 Aug 2026 17:27:50 +0000
Message-ID: <551956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551956
X-GitHub-Login: tiagohierath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Adds Pictogrep 0.4.2 as a new package.

  [Pictogrep](https://navylily.tv/pictogrep) is a local desktop application for finding, organizing, and storyboarding
  pictures using filenames and natural-language descriptions.

  The package:

  - Builds from the tagged v0.4.2 source with a fixed hash.
  - Backports the upstream local-request security hardening from [pictogrep@24170e8](https://github.com/tiagohierath/
  pictogrep/commit/24170e8921b6422b0b287edfea19df0c5bec105f).
  - Installs the executable, desktop entry, application icon, and license metadata.
  - Includes a `passthru.tests.version` package test.
  - Detects Nix installations and directs application updates through the package manager.

  Semantic model assets are downloaded and cached on first use; image analysis and searching happen locally.

  Release: https://github.com/tiagohierath/pictogrep/releases/tag/v0.4.2

  Additional verification:

  - `nixpkgs-vet`: passed
  - ARM64 Linux cross-build: passed
  - ARM64 executable smoke-tested under QEMU
  - Reproducibility rebuild: passed
  - Desktop entry validation: passed
  - Nix sandboxing enabled

  Automation disclosure: This package expression and pull request text were prepared with assistance from OpenAI Codex
  (GPT-5.6) and manually reviewed and understood by the contributor.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/551956
base-commit: 3e115947440d81a8c297d743aace06c19d1cc591
