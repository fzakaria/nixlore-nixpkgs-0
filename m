From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.aeneas: 2026.06.12 -> 2026.06.14
Date: Sun, 14 Jun 2026 12:38:58 +0000
Message-ID: <531644.patch.4f241557fbd0@nixpkgs.nixlore.dev>
In-Reply-To: <531644@nixpkgs.nixlore.dev>
References: <531644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531644/commits/4f241557fbd005e5bf86c9cb7f4a74d4ef39b4a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/aeneas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
index ea17be64e274..46a5e5827b44 100644
--- a/pkgs/development/ocaml-modules/aeneas/default.nix
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -16,7 +16,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "aeneas";
-  version = "2026.06.12";
+  version = "2026.06.14";
   __structuredAttrs = true;
 
   minimalOCamlVersion = "5.1";
@@ -25,7 +25,7 @@ buildDunePackage (finalAttrs: {
     owner = "AeneasVerif";
     repo = "aeneas";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-loTnCy4lNJki+dSShZ35jKyOWIh1XcPwN7oY7CyFa04=";
+    hash = "sha256-ef68sJtVdKlIr7IiZSehFlG87m1BjW5HSG8PYxbs3Lg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
