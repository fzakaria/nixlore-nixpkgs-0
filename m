From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.fix:_20250919_=E2=86=92_20261126?=
Date: Sat, 28 Nov 2026 07:03:01 +0000
Message-ID: <594463.patch.8858905b4f8a@nixpkgs.nixlore.dev>
In-Reply-To: <594463@nixpkgs.nixlore.dev>
References: <594463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594463/commits/8858905b4f8a05e8d2345b5628d59234c69aae95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9da8532f8e987084d8997bc4ab7ffbb87dff9ca5)
---
 pkgs/development/ocaml-modules/fix/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fix/default.nix b/pkgs/development/ocaml-modules/fix/default.nix
index b276f86cc415..e0b396c005bb 100644
--- a/pkgs/development/ocaml-modules/fix/default.nix
+++ b/pkgs/development/ocaml-modules/fix/default.nix
@@ -6,18 +6,16 @@
 
 buildDunePackage (finalAttrs: {
   pname = "fix";
-  version = "20250919";
+  version = "20261126";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
     owner = "fpottier";
     repo = "fix";
     tag = finalAttrs.version;
-    hash = "sha256-CVxOLlSKKX1kb1bi6IbSo7SH5GsVynI4de0c5NUmq+s=";
+    hash = "sha256-Huns1EfuTRugaaItDbFAlHsa4Wy2VB+fAZb+LWWw6ko=";
   };
 
-  minimalOCamlVersion = "4.03";
-
   meta = {
     homepage = "https://gitlab.inria.fr/fpottier/fix/";
     description = "Simple OCaml module for computing the least solution of a system of monotone equations";
