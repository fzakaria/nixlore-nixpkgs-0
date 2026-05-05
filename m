From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.11] vale: 3.13.0 -> 3.14.1
Date: Tue, 05 May 2026 04:26:38 +0000
Message-ID: <516733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516733
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of the following master PRs that landed after 25.11 cut:
- vale: 3.13.0 -> 3.13.1 (#487651)
- vale: 3.13.1 -> 3.14.0 (#499450)
- vale: 3.14.0 -> 3.14.1 (#501876)

No breaking changes between these versions; 3.14.x adds tree-sitter Java support and Dasel v3 support. The breaking Front Matter change was in 3.11.0, already in stable.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [x] Tested, as applicable:
  - [x] The package builds successfully (`nix-build -A vale`)
  - [x] Verified the binary works: `./result/bin/vale --version` returns `3.14.1`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] [25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05 release notes](https://github.com/NixOS/nixpkgs/blob/release-25.05/nixos/doc/manual/release-notes/rl-2505.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516733
base-commit: 41a7bd591bc47320390c829b9f16bfc59b25843c
