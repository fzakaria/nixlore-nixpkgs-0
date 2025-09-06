From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e-imzo-manager: 0.1.1 -> 1.0.2
Date: Sat, 06 Sep 2025 07:52:12 +0000
Message-ID: <440611.patch.c18c7d831754@nixpkgs.nixlore.dev>
In-Reply-To: <440611@nixpkgs.nixlore.dev>
References: <440611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440611/commits/c18c7d831754865f46aae38138639fc3cff2ad96
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo-manager/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
index 8b1497ae8d24..12468eda42dc 100644
--- a/pkgs/by-name/e-/e-imzo-manager/package.nix
+++ b/pkgs/by-name/e-/e-imzo-manager/package.nix
@@ -22,18 +22,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "e-imzo-manager";
-  version = "0.1.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "xinux-org";
     repo = "e-imzo";
     tag = finalAttrs.version;
-    hash = "sha256-uDaqkz2VDvqTgi+k8EGGKjLkjoH93xXHQcgUc1NVo30=";
+    hash = "sha256-JXALTSgxIULDHdw90RjxlNQiLT+GKrzpkqPlMY0h+8c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-rulWG4L/uN6+JBk+SzC0y57Pdw5N0Q1dJlpXGVo+vbQ=";
+    hash = "sha256-x9V0FHrSpM1pIWjDjcTuhPz4p0blXxKDJVvT0I0Op9M=";
   };
 
   strictDeps = true;
@@ -75,10 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/xinux-org/e-imzo";
     mainProgram = "E-IMZO-Manager";
     description = "GTK application for managing E-IMZO keys";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license = with lib.licenses; [ agpl3Plus ];
     platforms = lib.platforms.linux;
     teams = [ lib.teams.uzinfocom ];
   };
