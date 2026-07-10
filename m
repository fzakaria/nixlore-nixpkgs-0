From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.aeneas: 2026.07.01 -> 2026.07.16-bc2eb6f
Date: Fri, 10 Jul 2026 22:04:53 +0000
Message-ID: <540526.patch.8eba732ecaa5@nixpkgs.nixlore.dev>
In-Reply-To: <540526@nixpkgs.nixlore.dev>
References: <540526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540526/commits/8eba732ecaa51ffb4c9d935809dfcce144d908d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/aeneas/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
index ec4b15d39064..13e23a8839e4 100644
--- a/pkgs/development/ocaml-modules/aeneas/default.nix
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -17,7 +17,8 @@
 
 buildDunePackage (finalAttrs: {
   pname = "aeneas";
-  inherit (charon) version;
+  # Keep aeneas and charon in sync
+  version = "${charon.version}-bc2eb6f";
   __structuredAttrs = true;
 
   minimalOCamlVersion = "5.1";
@@ -26,7 +27,7 @@ buildDunePackage (finalAttrs: {
     owner = "AeneasVerif";
     repo = "aeneas";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-uQAGj3moRftf1OWIuzfRoFsO/tv0Hhx3X/8qRU0yOqk=";
+    hash = "sha256-V5+3pPpDhcrRGA9kmYmod3/pScwfYZEj6MJKsuhbROk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
