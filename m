From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] qui: 1.33.1 -> 1.35.0
Date: Tue, 24 Nov 2026 09:27:49 +0000
Message-ID: <592503.patch.adcc171b212e@nixpkgs.nixlore.dev>
In-Reply-To: <592503@nixpkgs.nixlore.dev>
References: <592503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592503/commits/adcc171b212eca2eec633520acca572fdd4b31c8
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb7f090e1594c1149ebe0f7e6f6651694f9659f6)
---
 pkgs/by-name/qu/qui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 59ae94051ac5..9653924dc7d6 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -15,12 +15,12 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
-  version = "1.33.1";
+  version = "1.35.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OW3KXiylC2AD5vw+uXnidwaST/ujbr+9yzoLh8qNJ/E=";
+    hash = "sha256-siNanqbdoYBPRCAznE5GrjSxdpGET6kzIVLrOsT3Yao=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
@@ -45,7 +45,7 @@ buildGo127Module (finalAttrs: {
         ;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-F+B1rj9fcgaDfPYC+8hUZfpNQNiiK9TnT/Ld68fW/WA=";
+      hash = "sha256-mSuYyypzioQ2H/CZG/LonTZvtZONk9gJk+5n5rJEO6I=";
     };
 
     postBuild = ''
@@ -57,7 +57,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-wJ2chWHNP24BH+QcIuJSWDfbMhPn0k0lc67QCN4w7uo=";
+  vendorHash = "sha256-p5dDcPhFgeA75Mi0Gv+F80H+TAQdjPqzmQSIQDMOnPQ=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
