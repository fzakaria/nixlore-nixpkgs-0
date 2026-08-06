From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ninja_utils: 1.0.0 -> 2.0.0
Date: Thu, 06 Aug 2026 13:45:27 +0000
Message-ID: <549880.patch.8c1063e4097c@nixpkgs.nixlore.dev>
In-Reply-To: <549880@nixpkgs.nixlore.dev>
References: <549880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549880/commits/8c1063e4097c6180fd6a42b42913c27d19dcf830
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ninja_utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ninja_utils/default.nix b/pkgs/development/ocaml-modules/ninja_utils/default.nix
index 9740694f71bf..4d34d68d686d 100644
--- a/pkgs/development/ocaml-modules/ninja_utils/default.nix
+++ b/pkgs/development/ocaml-modules/ninja_utils/default.nix
@@ -7,7 +7,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ninja_utils";
-  version = "1.0.0";
+  version = "2.0.0";
 
   minimalOCamlVersion = "4.12";
 
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "CatalaLang";
     repo = "ninja_utils";
     tag = finalAttrs.version;
-    hash = "sha256-2OYsZVk7/KYHXHTqAAEyVEHzcUCC+vBRU1s1XdfnWaE=";
+    hash = "sha256-chAVvgfS022BBslJKcnduR49VJaM8iz23Gfg6WCyT6w=";
   };
 
   propagatedBuildInputs = [ re ];
