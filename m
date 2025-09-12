From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.utop:_2.15.0_=E2=86=92_2.16.0?=
Date: Fri, 12 Sep 2025 17:14:29 +0000
Message-ID: <442419.patch.cb965e378b01@nixpkgs.nixlore.dev>
In-Reply-To: <442419@nixpkgs.nixlore.dev>
References: <442419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442419/commits/cb965e378b014d0f690415c5dc41859fea3f00b4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/utop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index ec650923b713..d6856fbaf211 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -16,7 +16,7 @@
 buildDunePackage rec {
   pname = "utop";
 
-  version = "2.15.0";
+  version = "2.16.0";
   propagatedBuildInputs = [
     findlib
     lambda-term
@@ -28,8 +28,8 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.11";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-community/utop/releases/download/${version}/utop-${version}.tar.gz";
-    hash = "sha256-dlneoKf3pbFuMAJO5oFEUXn4wPh2MOXNrlVCgNrNb6w=";
+    url = "https://github.com/ocaml-community/utop/releases/download/${version}/utop-${version}.tbz";
+    hash = "sha256-C595E10hMvshHL6ImUHP0NVMx7uAYrigRD44xUC4x2M=";
   };
 
   nativeBuildInputs = [
