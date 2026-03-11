From: "Haschwalth00B" <Haschwalth00B@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vegur: use installFonts hook
Date: Wed, 11 Mar 2026 16:52:27 +0000
Message-ID: <498949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498949
X-GitHub-Login: Haschwalth00B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrates `vegur` to use the `installFonts` setup hook instead of a manual `installPhase`.

Part of #495640

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality — built with `nix-build -A vegur`, confirmed fonts present in `result/share/fonts/opentype/`.
  - [ ] Ran `nixpkgs-review` on this PR.
- Nixpkgs Release Notes
  - N/A
- NixOS Release Notes
  - N/A
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498949
base-commit: e15402952b61d4b1bdb6e604b2698e3e697e8840
