From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.19.1 -> 3.20.1
Date: Tue, 19 Aug 2025 09:52:06 +0000
Message-ID: <434948.patch.acaabfc4b46f@nixpkgs.nixlore.dev>
In-Reply-To: <434948@nixpkgs.nixlore.dev>
References: <434948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434948/commits/acaabfc4b46f651bfde082eee3020f1f60f317dd
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/ocaml-modules/dune-rpc/default.nix | 4 ++--
 pkgs/development/tools/ocaml/dune/3.nix             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dune-rpc/default.nix b/pkgs/development/ocaml-modules/dune-rpc/default.nix
index 2814f4e8f5da..d5031728eda5 100644
--- a/pkgs/development/ocaml-modules/dune-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/dune-rpc/default.nix
@@ -4,8 +4,8 @@
   dune_3,
   csexp,
   stdune,
+  ocamlc-loc,
   ordering,
-  pp,
   xdg,
   dyn,
 }:
@@ -21,8 +21,8 @@ buildDunePackage {
   propagatedBuildInputs = [
     csexp
     stdune
+    ocamlc-loc
     ordering
-    pp
     xdg
     dyn
   ];
diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 059beb6372c6..c4dfd1374338 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -14,11 +14,11 @@ else
 
   stdenv.mkDerivation rec {
     pname = "dune";
-    version = "3.19.1";
+    version = "3.20.1";
 
     src = fetchurl {
       url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
-      hash = "sha256-oQOG+YDNqUF9FGVGa+1Q3SrvnJO50GoPf+7tsKFUEVg=";
+      hash = "sha256-8I6V3igo6JHWiQbkQwtRFwMihSB7W8aE/F1FZS6zDgo=";
     };
 
     nativeBuildInputs = [
