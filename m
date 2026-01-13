From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kpmcore: add bcachefs-tools
Date: Tue, 13 Jan 2026 07:08:42 +0000
Message-ID: <479594.patch.d9b0cc4e9bb0@nixpkgs.nixlore.dev>
In-Reply-To: <479594@nixpkgs.nixlore.dev>
References: <479594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479594/commits/d9b0cc4e9bb0e4b6f93fc0b526fa76cc53ca6795
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kpmcore/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kpmcore/default.nix b/pkgs/kde/gear/kpmcore/default.nix
index 7800962d6b3c..2cbb77920608 100644
--- a/pkgs/kde/gear/kpmcore/default.nix
+++ b/pkgs/kde/gear/kpmcore/default.nix
@@ -9,6 +9,7 @@
   smartmontools,
   systemdMinimal,
   util-linux,
+  bcachefs-tools,
   btrfs-progs,
   dosfstools,
   e2fsprogs,
@@ -23,7 +24,7 @@
   zfs,
 }:
 let
-  # https://github.com/KDE/kpmcore/blob/06f15334ecfbe871730a90dbe2b694ba060ee998/src/util/externalcommand_whitelist.h
+  # https://github.com/KDE/kpmcore/blob/v25.12.1/src/util/externalcommand_whitelist.h
   runtimeDeps = [
     cryptsetup
     lvm2
@@ -32,6 +33,7 @@ let
     systemdMinimal
     util-linux
 
+    bcachefs-tools
     btrfs-progs
     dosfstools
     e2fsprogs
