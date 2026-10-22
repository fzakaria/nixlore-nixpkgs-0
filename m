From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-veritas: init at 0.8.1
Date: Thu, 22 Oct 2026 13:45:51 +0000
Message-ID: <577378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577378
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-veritas`, a testing framework for GNU Guile with an embedded DSL, shuffled and concurrent runs, table-driven tests, doubles, snapshots and JUnit/JSON reports.

Upstream: https://codeberg.org/jjba23/veritas

Depends on `guile-fibers` and `guile-json`, both already in nixpkgs.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-veritas` succeeds
  - `guile -c '(use-modules (veritas veritas))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes



---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577378
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
