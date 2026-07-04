From: "bet4it" <bet4it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] xfstests: 2023.05.14 -> 2026.05.17
Date: Sat, 04 Jul 2026 06:57:27 +0000
Message-ID: <538315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538315
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #530783 to `release-26.05`.

The package currently fails to build on `release-26.05` with the current toolchain. This cherry-picks the update from `master`, which fixes the build failure.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] `nix build --no-link .#xfstests` succeeds on `release-26.05` after this backport.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538315
base-commit: af072d56841be6b40cb11464ce24da6be5215f91
