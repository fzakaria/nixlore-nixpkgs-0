From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-kracht: init at 0.3.1
Date: Thu, 22 Oct 2026 13:45:47 +0000
Message-ID: <577377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577377
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-kracht`, a utility library for GNU Guile with string, list, I/O, SQL and HTML-entity helpers.

Upstream: https://codeberg.org/jjba23/kracht


## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-kracht` succeeds
  - `guile -c '(use-modules (kracht strings))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

No Guile dependencies.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577377
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
