From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.symex: 0.2 -> 0.3
Date: Wed, 10 Jun 2026 04:43:03 +0000
Message-ID: <530215.patch.65de6ce3e936@nixpkgs.nixlore.dev>
In-Reply-To: <530215@nixpkgs.nixlore.dev>
References: <530215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530215/commits/65de6ce3e93628fd33135575e108f349ce0d1188
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/symex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/symex/default.nix b/pkgs/development/ocaml-modules/symex/default.nix
index b9ab401cefbb..f909bdb2e46a 100644
--- a/pkgs/development/ocaml-modules/symex/default.nix
+++ b/pkgs/development/ocaml-modules/symex/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "symex";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "symex";
     tag = finalAttrs.version;
-    hash = "sha256-KX+OHiCsAHEw0kBWLUDVakIcshUNXLYjm2f2le75Mj8=";
+    hash = "sha256-4p7FnaNP4GPatkpWBwD3OZYFlkKzyNoQFf4Kdc/39wo=";
   };
 
   propagatedBuildInputs = [
