From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.11] hyprland: 0.52.1 -> 0.52.2
Date: Thu, 07 May 2026 19:17:15 +0000
Message-ID: <517788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517788
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of the following master PR that landed after 25.11 cut:

- hyprland: 0.52.1 -> 0.52.2 ([#467721](https://github.com/NixOS/nixpkgs/pull/467721))

No breaking changes; patch-level release with bug fixes. See [upstream changelog](https://github.com/hyprwm/Hyprland/releases/tag/v0.52.2) for details.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [x] Tested, as applicable:
  - [x] The package builds successfully (`nix-build -A hyprland`)
  - [x] Verified the binary works: `XDG_RUNTIME_DIR=/tmp ./result/bin/hyprland --version` returns `0.52.2`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Ran `nixpkgs-review wip --branch release-25.11` — 28 packages built, 0 failed
- [ ] 25.11 Release Notes (or backporting [25.05 release notes](...))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517788
base-commit: c0915365b0b468e509c523653b1c6473b20d5734
