From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-bewaking: init at 0.4.2
Date: Thu, 22 Oct 2026 13:46:14 +0000
Message-ID: <577385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577385
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-bewaking`, a library that encrypts and authenticates data and provides a DSL for authentication and authorization in GNU Guile projects.

Upstream: https://codeberg.org/jjba23/bewaking

**Depends on `guile-uuid`, which is not in nixpkgs yet**: see the `guile-uuid: init at 0.9.1` PR.  This PR is a draft until that one is merged.  `guile-gcrypt` is already packaged.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-bewaking` succeeds
  - `guile -c '(use-modules (bewaking bewaking))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

Draft: needs the `guile-uuid` package first.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577385
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
