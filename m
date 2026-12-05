From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cascade: 1.2.1 -> 1.3.0
Date: Sat, 05 Dec 2026 15:51:50 +0000
Message-ID: <597985.patch.494e486c34ba@nixpkgs.nixlore.dev>
In-Reply-To: <597985@nixpkgs.nixlore.dev>
References: <597985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597985/commits/494e486c34baf077fe87fdf0535b6ce11688decb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cascade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
index 539f0fde842f..cd8ce0ec4dbf 100644
--- a/pkgs/development/ocaml-modules/cascade/default.nix
+++ b/pkgs/development/ocaml-modules/cascade/default.nix
@@ -18,7 +18,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "cascade";
-  version = "1.2.1";
+  version = "1.3.0";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildDunePackage (finalAttrs: {
     owner = "samoht";
     repo = "cascade";
     tag = finalAttrs.version;
-    hash = "sha256-rjuySiVqOq6Ywrozkt2mNaWyXQkXuSynBj8ebv9TLpE=";
+    hash = "sha256-ue9g+XI36AY7VlBLpcheYG1WbS7hPBtdqSaN22G52R8=";
   };
 
   propagatedBuildInputs = [
