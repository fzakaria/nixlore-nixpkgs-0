From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ocamlPackages.odig: remove unused input odoc
Date: Wed, 02 Sep 2026 05:18:23 +0000
Message-ID: <559002.patch.1c00120c45b6@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/1c00120c45b6543289b80aa6af65b92d896dcdcf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odig/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odig/default.nix b/pkgs/development/ocaml-modules/odig/default.nix
index 5c5ca7a5ba3c..b4daae121e73 100644
--- a/pkgs/development/ocaml-modules/odig/default.nix
+++ b/pkgs/development/ocaml-modules/odig/default.nix
@@ -3,7 +3,6 @@
   fetchurl,
   buildTopkgPackage,
   cmdliner,
-  odoc,
   b0,
 }:
 
@@ -18,7 +17,6 @@ buildTopkgPackage rec {
 
   buildInputs = [
     cmdliner
-    odoc
     b0
   ];
 
