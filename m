From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-scriba: init at 0.4.1
Date: Thu, 22 Oct 2026 13:45:44 +0000
Message-ID: <577376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577376
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-scriba`, a structured logging framework for GNU Guile with console, file and syslog back ends, a shared layout module and JSON output.

Upstream: https://codeberg.org/jjba23/scriba


## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-scriba` succeeds
  - `guile -c '(use-modules (scriba scriba))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Needed by `skapa` and `araneola`, whose packaging is submitted separately.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577376
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
