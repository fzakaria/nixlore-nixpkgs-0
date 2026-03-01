From: "luojiyin1987" <luojiyin1987@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Fix spelling typos in docs and module comments
Date: Sun, 01 Mar 2026 06:02:29 +0000
Message-ID: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Fix several spelling typos in documentation and module comments.

Fixes #495441

## Typos Fixed

| Typo | Correction | Location |
|------|------------|----------|
| Enqueing | Enqueuing | ci/github-script/merge.js |
| packge | package | ci/eval/compare/maintainers.nix |
| softwares | software | rl-2511.section.md |
| utlities | utilities | rl-2511.section.md |
| superseeded | superseded | rl-2511.section.md |
| Adresses | Addresses | rl-2405.section.md, kavita.nix |
| partiton | partition | repart.nix, amend-repart-definitions.py |
| sytemd | systemd | repart.nix |
| definiton | definition | amend-repart-definitions.py |
| Tommorow | Tomorrow | dconf.nix |
| appropiate | appropriate | hyprland.nix |
| modifiying | modifying | firefox.nix |
| comfirm | confirm | command-not-found.pl |

## Notes

- All fixes are in comments, documentation, or error messages only
- No API/variable name changes to avoid breaking changes

## Checklist

- [x] Changes are documentation/comment only
- [x] No breaking changes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495442
base-commit: e5de12531e9cdfcac2da5573c91c97b3188a5160
