From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lenkesamler: init at 0.0.2
Date: Thu, 22 Oct 2026 13:46:04 +0000
Message-ID: <577382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577382
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `lenkesamler`, a bookmark manager that keeps bookmarks in one Scheme file and writes them as a browser import, Markdown, Org, CSV, JSON or XBEL, with an importer and a dead-link checker.

Upstream: https://codeberg.org/jjba23/lenkesamler

Depends on `guile-json` and `guile-gnutls`, both already in nixpkgs.

The command is the upstream shell wrapper, installed next to the Guile modules
it runs.  `makeWrapper` puts `bash`, `coreutils`, `util-linux` and `guile` on
`PATH` and the Guile load paths of the propagated inputs in
`GUILE_LOAD_PATH`, so `lenkesamler --help` works out of the box.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#lenkesamler` succeeds
  - `./result/bin/lenkesamler --help` runs and prints the upstream usage text
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes



---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577382
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
