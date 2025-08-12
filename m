From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bitwuzla-cxx: 0.8.0 -> 0.8.2
Date: Tue, 12 Aug 2025 19:42:09 +0000
Message-ID: <433180.patch.d36c5d2485e4@nixpkgs.nixlore.dev>
In-Reply-To: <433180@nixpkgs.nixlore.dev>
References: <433180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433180/commits/d36c5d2485e439c0ea0367a315aea1f5f2672a2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
index f8daec215ef2..0d0f6baee780 100644
--- a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
+++ b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.8.0";
+  version = "0.8.2";
 in
 
 buildDunePackage {
@@ -17,7 +17,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/bitwuzla/ocaml-bitwuzla/releases/download/${version}/bitwuzla-cxx-${version}.tbz";
-    hash = "sha256-t8Vgbiec5m6CYV8bINJqs6uhx0YAJcRZeaWRGNoD6AQ=";
+    hash = "sha256-mDcjsNBEDEiA0FjJ7yw82iMzWsNc7CEsa+cr0eOkCK4=";
   };
 
   propagatedBuildInputs = [ zarith ];
