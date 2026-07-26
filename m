From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] dbeaver-bin: 26.0.5 -> 26.1.3
Date: Sun, 26 Jul 2026 05:30:09 +0000
Message-ID: <545847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545847
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/544907.

Replaces https://github.com/NixOS/nixpkgs/pull/545735, which was closed and cannot be reopened after its head branch was force-pushed to an unrelated root commit.

This backport was reconstructed as exactly one commit on the latest `release-26.05` tip. It preserves the validated DBeaver 26.1.3 source hashes for `x86_64-linux`, `aarch64-linux`, `x86_64-darwin`, and `aarch64-darwin`.

Also closes https://github.com/NixOS/nixpkgs/pull/545868

Validation:
- Evaluated `dbeaver-bin` for all four supported systems.
- Verified all four expected source hashes.
- Successfully built `dbeaver-bin` for `x86_64-linux`.
- Verified the resulting DBeaver launcher reports version 26.1.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545847
base-commit: 6868fdfa841fc69d283b32afad8d4f5d8f742db9
