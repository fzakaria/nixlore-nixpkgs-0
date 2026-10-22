From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lambdock: 0.6.7 -> 0.7.5
Date: Thu, 22 Oct 2026 13:46:38 +0000
Message-ID: <577392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577392
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates `lambdock` to 0.7.5.  The new release adds a pure-Scheme unit test
suite, expands the C test suites and fixes an out-of-bounds read when scoping
short CSS selectors.

0.7.5's tests resolve an icon through the GTK icon theme, and the previous
check environment had no themes installed, so two test binaries now abort with
`Failed to resolve icon 'utilities-terminal'`.  The check phase runs with
`hicolor-icon-theme` and `adwaita-icon-theme` in `XDG_DATA_DIRS` instead.

Upstream: https://codeberg.org/jjba23/lambdock/releases/tag/v0.7.5

## Things done

- Built on platform: x86_64-linux (`nix build .#lambdock` on this branch,
  checks included)
- [x] Tested, as applicable
- [ ] Tested compilation of all packages that depend on this change
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577392
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
