From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains.*: 2026.2 patch release updates
Date: Thu, 10 Sep 2026 18:19:07 +0000
Message-ID: <561966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561966
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Grouped update of JetBrains binary IDEs to the latest 2026.2.x patch releases, generated with `pkgs/applications/editors/jetbrains/updater/main.py`.
```
jetbrains.clion: 2026.2.0.1 -> 2026.2.2
jetbrains.datagrip: 2026.2.2 -> 2026.2.5
jetbrains.gateway: 2026.2 -> 2026.2.2
jetbrains.goland: 2026.2.0.1 -> 2026.2.2.1
jetbrains.idea: 2026.2.0.1 -> 2026.2.2
jetbrains.phpstorm: 2026.2.0.1 -> 2026.2.2
jetbrains.pycharm: 2026.2.0.1 -> 2026.2.2
jetbrains.rider: 2026.2.0.1 -> 2026.2.1
jetbrains.ruby-mine: 2026.2 -> 2026.2.2
jetbrains.rust-rover: 2026.2.1 -> 2026.2.2
jetbrains.webstorm: 2026.2.0.1 -> 2026.2.2
```
`jetbrains.dataspell` and `jetbrains.mps` were already at the latest upstream version.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of `jetbrains.rust-rover` on x86_64-linux

## Test plan

- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.rust-rover`
- [ ] `nixpkgs-review pr <number>` (CI / reviewers)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561966
base-commit: 7de9926b004901f172e4fc5a1ea72da556267c3b
