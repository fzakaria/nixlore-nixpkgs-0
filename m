From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bstr: 0.0.2 -> 0.0.4
Date: Thu, 20 Nov 2025 19:52:28 +0000
Message-ID: <463544.patch.07a9bb342071@nixpkgs.nixlore.dev>
In-Reply-To: <463544@nixpkgs.nixlore.dev>
References: <463544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463544/commits/07a9bb342071ab0d73ac0686e2b12ebeabdd1719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bstr/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bstr/default.nix b/pkgs/development/ocaml-modules/bstr/default.nix
index c6f7b2b44d28..9ec7bb335456 100644
--- a/pkgs/development/ocaml-modules/bstr/default.nix
+++ b/pkgs/development/ocaml-modules/bstr/default.nix
@@ -6,19 +6,22 @@
 
 buildDunePackage (finalAttrs: {
   pname = "bstr";
-  version = "0.0.2";
+  version = "0.0.4";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/bstr/releases/download/v${finalAttrs.version}/bstr-${finalAttrs.version}.tbz";
-    hash = "sha256-/zvzCBzT014OesTmxGBDB98ZRU++YNDLUZ8uaDK3keM=";
+    hash = "sha256-ZAg28VstVVvfI2b213g5JuEVmK1+lFV7Fnx4WyVfSFY=";
   };
 
   meta = {
     description = "A simple library for bigstrings";
     homepage = "https://git.robur.coop/robur/bstr";
-    license = lib.licenses.mit;
+    license = [
+      lib.licenses.mit
+      lib.licenses.isc
+    ];
     maintainers = [ lib.maintainers.vbgl ];
   };
 })
