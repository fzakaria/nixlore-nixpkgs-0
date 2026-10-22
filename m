From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-uuid: init at 0.9.1
Date: Thu, 22 Oct 2026 13:45:41 +0000
Message-ID: <577375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577375
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `guile-uuid`, the RFC 9562 UUID library for GNU Guile, which supports generating versions 1 and 3-8 and parsing any variant and version in hex-and-dash form.

Upstream: https://codeberg.org/elb/guile-uuid


## Things done

- Built on platform: x86_64-linux (`nix build .#` on this branch)
- [x] Tested, as applicable:
  - `nix build .#guile-uuid` succeeds
  - `guile -c '(use-modules (uuid generate))'` succeeds against the built package
- [ ] Tested compilation of all packages that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

## Notes

-

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577375
base-commit: 06f7e8a8527ce52764ce28408ce138897641cd52
