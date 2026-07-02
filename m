From: "GitanElyon" <GitanElyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qst: init at 0.10.0
Date: Thu, 02 Jul 2026 04:37:13 +0000
Message-ID: <537663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537663
X-GitHub-Login: GitanElyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial package addition for `qst`, a community-driven CLI quick script tool written in Rust. I have also added myself to the maintainer list. The home page can be found at https://github.com/GitanElyon/qst.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537663
base-commit: 3130a1cf8f7c794ea5a4760c3fa4c745d64ec269
