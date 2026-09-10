From: "gaetinux" <gaetinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kdrive: init at 3.8.7.1
Date: Thu, 10 Sep 2026 20:48:20 +0000
Message-ID: <561995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561995
X-GitHub-Login: gaetinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Adds the Infomaniak kDrive desktop synchronization client at version 3.8.7.1.

  The package wraps the official x86_64 AppImage and installs its desktop entry and application icon.

  `meta.license` is `gpl3Plus`: the client is published under GPL-3.0-or-later at
  https://github.com/Infomaniak/desktop-kDrive, and tag `3.8.7` corresponds to the packaged
  3.8.7.1 build. kDrive is a commercial cloud service, but the desktop client itself is not
  proprietary.

  `sourceProvenance = [ binaryNativeCode ]` records that the official AppImage is packaged rather
  than built from source. Upstream vendors part of its dependency tree (three git submodules plus
  a `src/3rdparty` tree), so a source build is a significantly larger piece of work — happy to
  look into one if reviewers would prefer that.

  Assisted-by: ChatGPT (GPT-5.6 Sol)
  Assisted-by: Claude Code (Claude Opus 5)

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561995
base-commit: fbc305bceeaf8195be63c3990f7c286c7e7876d3
