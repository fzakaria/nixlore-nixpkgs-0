From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahk_x11: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:16:46 +0000
Message-ID: <492726.patch.a65616e7c9db@nixpkgs.nixlore.dev>
In-Reply-To: <492726@nixpkgs.nixlore.dev>
References: <492726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492726/commits/a65616e7c9db7f82660fc46cbfc6888ec7f00e6c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahk_x11/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
index 22ddf27dc20c..b088ae250cc0 100644
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ b/pkgs/by-name/ah/ahk_x11/package.nix
@@ -62,7 +62,7 @@ crystal.buildCrystalPackage {
 
   postInstall = ''
     install -Dm644 -t $out/share/licenses/ahk_x11/ LICENSE
-    install -Dm644 -t $out/share/pixmaps/ assets/ahk_x11.png
+    install -Dm644 -t $out/share/icons/hicolor/48x48/apps/ assets/ahk_x11.png
     install -Dm644 -t $out/share/applications/ assets/*.desktop
     install -Dm644 assets/ahk_x11-mime.xml $out/share/mime/packages/ahk_x11.xml
   '';
