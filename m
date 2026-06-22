From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "linux_6_12: 6.12.93 -> 6.12.94"
Date: Mon, 22 Jun 2026 10:20:32 +0000
Message-ID: <534203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2fe2a70111d704638186ee46f2ca71e0bc1f2974.
For now.  It caused -small channel blocking issues; see:
https://github.com/NixOS/nixpkgs/pull/533282#issuecomment-4767071391

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534203
base-commit: ed9fe94e21d14952edefd3fb9015571567d0b188
