From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] love2d: Fix Darwin/macOS support - resolves linking issues
Date: Sat, 20 Sep 2025 10:56:27 +0000
Message-ID: <444598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444598
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes Love2D Darwin/macOS support by resolving critical linking issues. Changes libtool to use -dynamiclib instead of -bundle for Darwin, fixes macOS function calls, and uses lua5_1 instead of luajit on Darwin. Closes #369476. All tests pass.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444598
base-commit: 484ef2a07191c958e5b56a4ee89bcaeef2705db1
