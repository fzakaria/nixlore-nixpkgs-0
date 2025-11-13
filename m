From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] platforms: drop REISERFS_FS
Date: Thu, 13 Nov 2025 14:19:35 +0000
Message-ID: <461260.patch.2459f7a59630@nixpkgs.nixlore.dev>
In-Reply-To: <461260@nixpkgs.nixlore.dev>
References: <461260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461260/commits/2459f7a59630d9034e92a59b5a158fb38978338c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 9c9010b9fb46..c0b893fdf361 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -85,7 +85,6 @@ rec {
         BLK_DEV_DM m
         DM_CRYPT m
         MD y
-        REISERFS_FS m
         BTRFS_FS m
         XFS_FS m
         JFS_FS m
@@ -430,7 +429,6 @@ rec {
         BLK_DEV_DM m
         DM_CRYPT m
         MD y
-        REISERFS_FS m
         EXT4_FS m
         USB_STORAGE_CYPRESS_ATACB m
 
@@ -475,7 +473,6 @@ rec {
         FRAMEBUFFER_CONSOLE y
         EXT2_FS y
         EXT3_FS y
-        REISERFS_FS y
         MAGIC_SYSRQ y
 
         # The kernel doesn't boot at all, with FTRACE
