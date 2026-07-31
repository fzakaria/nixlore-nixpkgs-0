From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] valhalla: add karlbeecken to maintainers
Date: Fri, 31 Jul 2026 11:22:28 +0000
Message-ID: <547718.patch.b5d66a98db3d@nixpkgs.nixlore.dev>
In-Reply-To: <547718@nixpkgs.nixlore.dev>
References: <547718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547718/commits/b5d66a98db3de26e1774b03a0c5a380bb8b6d300
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valhalla/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index c413808d84d5..227c31b5b12d 100644
--- a/pkgs/by-name/va/valhalla/package.nix
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -98,7 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open Source Routing Engine for OpenStreetMap";
     homepage = "https://valhalla.readthedocs.io/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.Thra11 ];
+    maintainers = with lib.maintainers; [
+      Thra11
+      karlbeecken
+    ];
     pkgConfigModules = [ "libvalhalla" ];
     platforms = lib.platforms.unix;
   };
