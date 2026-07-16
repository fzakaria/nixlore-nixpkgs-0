From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: support aarch64-linux
Date: Thu, 16 Jul 2026 01:05:07 +0000
Message-ID: <542427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542427
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add **aarch64-linux** via the official `arm64` AppImage, keeping the existing extract/wrap + auto-update disable path used on x86_64-linux

> **Depends on #542338 merging first.** Stacked on the 4.2.985 version bump. Merge that PR before this one; rebase onto `master` after it lands.

## Follow-ups
After this: aarch64-darwin (#542339), which depends on update → linux arm.

## Test plan
- [x] `nix-build -A beeper --argstr system aarch64-linux`
- [ ] OfBorg `aarch64-linux` (after #542338)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542427
base-commit: 88f00c40d1b7581ded7994db65b0c1ea05e28517
