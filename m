From: "luojiyin1987" <luojiyin1987@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix spelling typos in docs and module comments
Date: Sun, 01 Mar 2026 06:02:14 +0000
Message-ID: <495441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495441
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Found several spelling typos in documentation and module comments while reviewing the codebase.

## Typos Fixed

| Typo | Correction | Location |
|------|------------|----------|
| Enqueing | Enqueuing | ci/github-script/merge.js |
| packge | package | ci/eval/compare/maintainers.nix |
| softwares | software | nixos/doc/manual/release-notes/rl-2511.section.md |
| utlities | utilities | nixos/doc/manual/release-notes/rl-2511.section.md |
| superseeded | superseded | nixos/doc/manual/release-notes/rl-2511.section.md |
| Adresses | Addresses | rl-2405.section.md, kavita.nix |
| partiton | partition | repart.nix, amend-repart-definitions.py |
| sytemd | systemd | repart.nix |
| definiton | definition | amend-repart-definitions.py |
| Tommorow | Tomorrow | dconf.nix |
| appropiate | appropriate | hyprland.nix |
| modifiying | modifying | firefox.nix |
| comfirm | confirm | command-not-found.pl |

## Notes

- All fixes are in comments, documentation, or error messages
- No API/variable name changes (e.g., `packageOverriden` was intentionally left unchanged to avoid breaking user configs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495441
