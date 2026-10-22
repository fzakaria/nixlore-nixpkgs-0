From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iter-vitae: init at 1.0.1
Date: Thu, 22 Oct 2026 13:46:01 +0000
Message-ID: <577381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577381
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `iter-vitae`, a resume and CV generator written in GNU Guile: a Scheme description of your CV goes in, a web site and a printable document come out.

Upstream: https://codeberg.org/jjba23/iter-vitae


The command is the upstream shell wrapper, installed next to the Guile modules
it runs.  `makeWrapper` puts `bash`, `coreutils`, `util-linux` and `guile` on
`PATH` and the Guile load paths of the propagated inputs in
`GUILE_LOAD_PATH`, so `iter-vitae --help` works out of the box.

## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#iter-vitae` succeeds
  - `./result/bin/iter-vitae --help` runs and prints the upstream usage text
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

No Guile dependencies; the two shipped CSS themes are installed.


---

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577381
base-commit: 7b995718d7e1f4d52aee88f576202de9c63fa703
