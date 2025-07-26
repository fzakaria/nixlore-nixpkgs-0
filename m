From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] snis-assets: update meta
Date: Sat, 26 Jul 2025 14:37:52 +0000
Message-ID: <428618.patch.baa62500e9bd@nixpkgs.nixlore.dev>
In-Reply-To: <428618@nixpkgs.nixlore.dev>
References: <428618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428618/commits/baa62500e9bd11a0da04c4dd91d1804a34018687
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sn/snis-assets/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sn/snis-assets/package.nix b/pkgs/by-name/sn/snis-assets/package.nix
index 402ba229d172..67e64aed9db0 100644
--- a/pkgs/by-name/sn/snis-assets/package.nix
+++ b/pkgs/by-name/sn/snis-assets/package.nix
@@ -25,17 +25,21 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Assets for Space Nerds In Space, a multi-player spaceship bridge simulator";
     homepage = "https://smcameron.github.io/space-nerds-in-space/";
-    license = [
-      licenses.cc-by-sa-30
-      licenses.cc-by-30
-      licenses.cc0
-      licenses.publicDomain
+    downloadPage = "https://github.com/marcin-serwin/snis-assets-snapshotter";
+    license = with lib.licenses; [
+      gpl2Plus
+      cc-by-sa-30
+      cc-by-40
+      cc-by-30
+      cc0
+      publicDomain
+      free
     ];
-    maintainers = with maintainers; [ pentane ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ pentane ];
+    platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
   };
 })
