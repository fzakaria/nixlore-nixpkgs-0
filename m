From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.goblint-cil: 2.1.1 -> 2.2.1
Date: Mon, 16 Nov 2026 14:18:55 +0000
Message-ID: <589045.patch.30f87443e769@nixpkgs.nixlore.dev>
In-Reply-To: <589045@nixpkgs.nixlore.dev>
References: <589045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589045/commits/30f87443e76948f3a89b29ab254a0fe8b58a9269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/goblint-cil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
index 552585e1d0d2..3f9f67389f8b 100644
--- a/pkgs/development/ocaml-modules/goblint-cil/default.nix
+++ b/pkgs/development/ocaml-modules/goblint-cil/default.nix
@@ -16,7 +16,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "goblint-cil";
-  version = "2.1.1";
+  version = "2.2.1";
 
   minimalOCamlVersion = "4.12";
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ buildDunePackage (finalAttrs: {
     owner = "goblint";
     repo = "cil";
     tag = finalAttrs.version;
-    hash = "sha256-nfu8LqTNyx/pkTlAHSay8q3KSYQ+asNAnnZjPUhkNwg=";
+    hash = "sha256-Od7C20us25UCJXbOZOpOlWbDA3hI3vU3BXY87/a9oL4=";
   };
 
   nativeBuildInputs = [
