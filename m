From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-dbd-mysql: init at 2.1.8
Date: Thu, 22 Oct 2026 13:46:24 +0000
Message-ID: <577389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577389
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-dbd-mysql`, the MariaDB/MySQL plugin for `guile-dbi`.  The configure script looks for `libmariadb`, which MariaDB's connector keeps in `lib/mariadb`, so the build adds that directory to the linker search path.

Upstream: https://codeberg.org/jjba23/guile-dbi

**Depends on `guile-dbi`**: see that PR.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-dbd-mysql` succeeds
  - `guile -c '(use-modules ())'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Draft: needs the `guile-dbi` package first.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577389
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
