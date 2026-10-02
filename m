From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.eris: 1.0.0-unstable-2026-03-11 -> 1.0.0-unstable-2026-09-30
Date: Fri, 02 Oct 2026 08:37:36 +0000
Message-ID: <569365.patch.8c2635d61fca@nixpkgs.nixlore.dev>
In-Reply-To: <569365@nixpkgs.nixlore.dev>
References: <569365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569365/commits/8c2635d61fcae92d979c58e931b656ca2635a06a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eris/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eris/default.nix b/pkgs/development/ocaml-modules/eris/default.nix
index c59d55ba0441..d02777e6efbc 100644
--- a/pkgs/development/ocaml-modules/eris/default.nix
+++ b/pkgs/development/ocaml-modules/eris/default.nix
@@ -22,7 +22,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "eris";
-  version = "1.0.0-unstable-2026-03-11";
+  version = "1.0.0-unstable-2026-09-30";
 
   minimalOCamlVersion = "4.14";
   __structuredAttrs = true;
@@ -30,8 +30,8 @@ buildDunePackage (finalAttrs: {
   src = fetchFromCodeberg {
     owner = "eris";
     repo = "ocaml-eris";
-    rev = "ced19e6054b4fcf546930a9ecee06055908c0b73";
-    hash = "sha256-Yng7liiDS3Pupr9c4J5vNIyomxwjPLn2GJHIO12rIWc=";
+    rev = "142882564bb587375e690182e48cb438e207173a";
+    hash = "sha256-NEckZ1+oD+UWQ9aoYvjGs6ucrFenWFihYoiTHXh9ohw=";
   };
 
   dunePackages = [
