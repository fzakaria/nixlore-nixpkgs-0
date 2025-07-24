From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "coin3d: 4.0.3 -> 4.0.4"
Date: Thu, 24 Jul 2025 12:04:04 +0000
Message-ID: <428028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428028
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#420051

This change needs to be reverted as FreeCAD now crashes when creating and opening files, as well as when changing some settings, making the program unusable (https://github.com/FreeCAD/FreeCAD/issues/22695).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428028
base-commit: 974b7c9047733353fd661f467d511f0bdac1c670
