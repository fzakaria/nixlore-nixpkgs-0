From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] systemdgenie: clean up meta
Date: Sat, 11 Oct 2025 18:49:59 +0000
Message-ID: <451085.patch.3d892c3d5b81@nixpkgs.nixlore.dev>
In-Reply-To: <451085@nixpkgs.nixlore.dev>
References: <451085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451085/commits/3d892c3d5b815c8d25d6929225efd46e0bb200ec
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/systemdgenie/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
index 9bfb4711b1ca..dba5e019fda3 100644
--- a/pkgs/applications/system/systemdgenie/default.nix
+++ b/pkgs/applications/system/systemdgenie/default.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation {
     kdePackages.kxmlgui
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Systemd management utility";
     mainProgram = "systemdgenie";
     homepage = "https://kde.org";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.pasqui23 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.pasqui23 ];
+    platforms = lib.platforms.linux;
   };
 }
