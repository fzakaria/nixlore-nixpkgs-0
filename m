From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.licenses: drop in favor of bsd3Lbnl
Date: Mon, 01 Sep 2025 19:50:04 +0000
Message-ID: <439307.patch.d1d63d0dcfac@nixpkgs.nixlore.dev>
In-Reply-To: <439307@nixpkgs.nixlore.dev>
References: <439307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439307/commits/d1d63d0dcfac80bc7610d553b943c8011a72389a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same license
---
 lib/licenses.nix                     | 5 -----
 pkgs/by-name/ra/radiance/package.nix | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d5cab5fbcbf4..830294378eb3 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1175,11 +1175,6 @@ lib.mapAttrs mkLicense (
       url = "https://qwt.sourceforge.io/qwtlicense.html";
     };
 
-    radiance = {
-      fullName = "The Radiance Software License, Version 2.0";
-      url = "https://github.com/LBNL-ETA/Radiance/blob/master/License.txt";
-    };
-
     ruby = {
       spdxId = "Ruby";
       fullName = "Ruby License";
diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
index 7cc51249f979..3d67eac17466 100644
--- a/pkgs/by-name/ra/radiance/package.nix
+++ b/pkgs/by-name/ra/radiance/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Validated Lighting Simulation Tool";
     homepage = "https://github.com/LBNL-ETA/Radiance";
-    license = lib.licenses.radiance;
+    license = lib.licenses.bsd3Lbnl;
     maintainers = with lib.maintainers; [ robwalt ];
     mainProgram = "rad";
   };
