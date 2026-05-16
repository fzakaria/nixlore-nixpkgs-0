From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Sat, 16 May 2026 02:22:42 +0000
Message-ID: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] \`nix-build -A python3Packages.smpclient\` (182 tests pass, 14 skipped)
- [x] Tested basic functionality of all binary files
- [x] 25.11 Release Notes are up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Summary

Upstream migrated from \`poetry-core\` / \`poetry-dynamic-versioning\` to \`hatchling\` / \`hatch-vcs\`. The build system inputs are updated accordingly; \`pythonRelaxDeps\` still relaxes \`smp\` because the \`smp\` package reports version \`0\` in nixpkgs.

Changelog: https://github.com/intercreate/smpclient/releases/tag/7.0.0

## Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520696
base-commit: d6884debd31187ee70acb51e6806c4fb3f497a0e
