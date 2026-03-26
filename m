From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.utop: 2.16.0 -> 2.17.0
Date: Thu, 26 Mar 2026 21:17:49 +0000
Message-ID: <503857.patch.af5631304546@nixpkgs.nixlore.dev>
In-Reply-To: <503857@nixpkgs.nixlore.dev>
References: <503857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503857/commits/af563130454643e761ef3a39642e930ddf8eeffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/utop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index d6856fbaf211..5f931c391ab6 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -16,7 +16,7 @@
 buildDunePackage rec {
   pname = "utop";
 
-  version = "2.16.0";
+  version = "2.17.0";
   propagatedBuildInputs = [
     findlib
     lambda-term
@@ -29,7 +29,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/ocaml-community/utop/releases/download/${version}/utop-${version}.tbz";
-    hash = "sha256-C595E10hMvshHL6ImUHP0NVMx7uAYrigRD44xUC4x2M=";
+    hash = "sha256-FOGTkf+LGMFbARc3TU0PxXIAUJV72AKYZQVkuJT6hdo=";
   };
 
   nativeBuildInputs = [
