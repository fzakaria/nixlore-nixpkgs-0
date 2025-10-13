From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Mon, 13 Oct 2025 00:03:20 +0000
Message-ID: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#435749

This patch broke pkgsStatic.pytest (and all its children).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/451506
base-commit: 5cbc433bd4f0c87caa451b140e5a2965885a3683
