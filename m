From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oelint-adv: 8.2.2 -> 9.7.1
Date: Sat, 16 May 2026 02:25:41 +0000
Message-ID: <520698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520698
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] \`nix-build -A python3Packages.oelint-parser\` (177 tests pass)
  - [x] \`nix-build -A oelint-adv\` (4021 tests pass)
- [x] 25.11 Release Notes are up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Summary

- Bumps \`python3Packages.oelint-parser\` to 8.11.2 (needed by oelint-adv 9.7.1 which requires \`oelint-parser ~= 8.11\`). Supersedes #506486.
- Bumps \`oelint-adv\` to 9.7.1. Upstream replaced \`setup.cfg\` with \`pyproject.toml\`, so the \`postPatch\` substitution target is updated accordingly.

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.7.1

## Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520698
base-commit: 625868b0c419fbcfd8b6d4f351f709a6ccd7ef64
