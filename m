From: "Oxy8" <Oxy8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] protege-distribution: 5.6.3 -> 5.6.8
Date: Sat, 27 Dec 2025 04:58:32 +0000
Message-ID: <474502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474502
X-GitHub-Login: Oxy8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates protege-distribution to version 5.6.8 and refactors the build process.

### Changes
* **Source Build:** Switched from using the pre-packaged upstream binary to building Protege from source.
* **Plugin Management:** Converted plugin handling to a fully declarative approach. The build no longer relies on external declarations or upstream bundles to determine the plugin set; instead, plugins are explicitly defined and injected into the `plugins/` directory during the install phase.
* **Maintenance:** Added myself (@Oxy8) to the maintainers list.


Changelog: https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.8


- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474502
base-commit: 4eec65df50d796a8fd9c146a09b5007916ce376b
