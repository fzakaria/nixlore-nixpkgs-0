From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ci: update pinned"
Date: Sun, 05 Jul 2026 15:43:01 +0000
Message-ID: <538708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538708
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#538674 because it cannot be backported.

See:
- https://github.com/NixOS/nixpkgs/pull/538699
- https://github.com/NixOS/nixpkgs/pull/536372

Draft until discussion is resolved; maybe there's a clean way we _can_ backport?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538708
base-commit: 148ae81bd6442f5dd53eea1f70d7e6b6a471fead
