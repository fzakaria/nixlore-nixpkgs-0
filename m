From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] maintainer-list: Fix M0ustach3 maintainer entry
Date: Tue, 27 Jan 2026 16:19:59 +0000
Message-ID: <484426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484426
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Backport of #484155 to release-25.11.

Only the second commit (M0ustach3 maintainer entry fix) was applicable to this release branch. The first commit (danklinux team members reference fix) could not be cherry-picked because the affected modules (`dsearch.nix`, `dms-shell.nix`, `dms-greeter.nix`) do not exist on release-25.11.

This fixes evaluation errors when accessing `meta.maintainers` in the `memos` and `crowdsec` NixOS modules, where the maintainer attribute name had typos that didn't match the maintainer-list entry.

## Original PR

- #484155

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484426
base-commit: f0ff75b1658f0e32e2040bf3dc2651d1ee46eb8f
