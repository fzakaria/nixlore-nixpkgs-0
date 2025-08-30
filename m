From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lxde.gtk2-x11: drop alias
Date: Sat, 30 Aug 2025 22:36:05 +0000
Message-ID: <438741.patch.3765c4c455bf@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/3765c4c455bfbafc991c7cc168db7f3c0e96e703
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index ae365d7d7d2c..80fe6384b877 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -7,7 +7,7 @@
 lib.makeScope pkgs.newScope (
   self: with self; {
 
-    inherit (pkgs) gtk2-x11;
+    gtk2-x11 = throw "'lxde.gtk2-x11' has been removed. Use 'gtk2-x11' directly."; # added 2025-08-31
 
     lxappearance = throw "'lxappearance' has been moved to top-level."; # added 2025-08-31
 
