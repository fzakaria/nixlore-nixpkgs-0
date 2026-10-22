From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-olive-css: init at 0.6.4
Date: Thu, 22 Oct 2026 13:45:54 +0000
Message-ID: <577379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577379
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-olive-css`, a utility-first CSS framework whose utilities and variants are Scheme values compiled to CSS, with tree shaking built in.

Upstream: https://codeberg.org/jjba23/olive-css


## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-olive-css` succeeds
  - `guile -c '(use-modules (olive-css main))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

No Guile dependencies.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577379
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
