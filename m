From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove obsolete update script
Date: Sat, 05 Dec 2026 04:26:56 +0000
Message-ID: <597795.patch.61c0e5f08220@nixpkgs.nixlore.dev>
In-Reply-To: <597795@nixpkgs.nixlore.dev>
References: <597795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597795/commits/61c0e5f08220c814ab25ca8fdaa507f59895a4e2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/update.sh | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100755 pkgs/os-specific/linux/kernel/update.sh

diff --git a/pkgs/os-specific/linux/kernel/update.sh b/pkgs/os-specific/linux/kernel/update.sh
deleted file mode 100755
index 95894ff8ad65..000000000000
--- a/pkgs/os-specific/linux/kernel/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env bash
-cd "$(dirname "$(readlink -f "$0")")" || exit
-
-echo "Update linux (mainline)"
-COMMIT=1 ./update-mainline.py || echo "update-mainline failed with exit code $?"
