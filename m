From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gns3-gui: 2.2.51 -> 2.2.54
Date: Sun, 16 Nov 2025 09:36:40 +0000
Message-ID: <462174.patch.77faa10d7d50@nixpkgs.nixlore.dev>
In-Reply-To: <462174@nixpkgs.nixlore.dev>
References: <462174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462174/commits/77faa10d7d50fd6c35ca23a22bdb56474c4d089f
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
index c43315d25a99..61ef3cba0302 100644
--- a/pkgs/applications/networking/gns3/default.nix
+++ b/pkgs/applications/networking/gns3/default.nix
@@ -15,14 +15,14 @@ in
 {
   guiStable = mkGui {
     channel = "stable";
-    version = "2.2.51";
-    hash = "sha256-HXuhaJEcr33qYm2v/wFqnO7Ba4lyZgSzvh6dkNZX9XI=";
+    version = "2.2.54";
+    hash = "sha256-rR7hrNX7BE86x51yaqvTKGfcc8ESnniFNOZ8Bu1Yzuc=";
   };
 
   guiPreview = mkGui {
     channel = "stable";
-    version = "2.2.51";
-    hash = "sha256-HXuhaJEcr33qYm2v/wFqnO7Ba4lyZgSzvh6dkNZX9XI=";
+    version = "2.2.54";
+    hash = "sha256-rR7hrNX7BE86x51yaqvTKGfcc8ESnniFNOZ8Bu1Yzuc=";
   };
 
   serverStable = mkServer {
