From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-dbi: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:18 +0000
Message-ID: <577386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577386
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-dbi`, the generic database interface for GNU Guile.  The package is split like upstream: this one is the front end and `guile-dbd-sqlite3`, `guile-dbd-mysql` and `guile-dbd-postgresql` are submitted as separate PRs.

Upstream: https://github.com/opencog/guile-dbi


## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-dbi` succeeds
  - `guile -c '(use-modules ())'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

The database-dependent plugins are separate packages.


---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577386
base-commit: cccd95b9219857e5bd2c5055709fd5a4d5836dd8
