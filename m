From: "Chaxiraxi" <Chaxiraxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-copilot-cli: 1.0.26 -> 1.0.61
Date: Sat, 13 Jun 2026 14:30:15 +0000
Message-ID: <531383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531383
X-GitHub-Login: Chaxiraxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adjusts the packaging for the current upstream universal tarball: it now contains bundled `linuxmusl-*` native artifacts, and on glibc Linux `autoPatchelf` tries to process them and fails on missing musl libc dependencies. This change removes those musl-only artifacts during install so the package builds successfully while preserving the existing Linux package layout.

This upgrade has been fully automated using GPT-5.4 through GitHub Copilot CLI.

Edit: Added `Assisted-by` in the commit.
~~The git commit doesn't include the required `Assisted-by` as mentionned in the AI Policy since I made the edits directly through GitHub's web interface. I hope this is not a big deal for a simple package version bump.~~
 
 Upstream release notes:
 - https://github.com/github/copilot-cli/releases/tag/v1.0.61
 
pbsds edit: closes https://github.com/NixOS/nixpkgs/pull/522591

 ## Things done
 
 - Built on platform:
   - [x] x86_64-linux
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
   - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531383
base-commit: 18c75ea2a306271ac3ad4811f817822e918c0af7
