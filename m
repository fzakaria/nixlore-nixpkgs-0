From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.11] zoxide: 0.9.8 -> 0.9.9
Date: Wed, 06 May 2026 21:08:26 +0000
Message-ID: <517436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517436
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of the following master PR that landed after 25.11 cut:

- zoxide: 0.9.8 -> 0.9.9 (#485581)

No breaking changes; patch-level release with bug fixes and minor improvements. See [upstream changelog](https://github.com/ajeetdsouza/zoxide/blob/v0.9.9/CHANGELOG.md) for details.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [x] Tested, as applicable:
  - [x] The package builds successfully (`nix-build -A zoxide`)
  - [x] Verified the binary works: `./result/bin/zoxide --version` returns `0.9.9`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Ran `nixpkgs-review wip --branch release-25.11` — 8 packages built, 0 failed
- [ ] 25.11 Release Notes (or backporting [25.05 release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517436
base-commit: fa076796af593da7d56eb4d32ed7ddee9617aa6c
