From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.dscheck:_0.5.0_=E2=86=92_0.6.0?=
Date: Sat, 01 Aug 2026 16:21:10 +0000
Message-ID: <548124.patch.1e09027010b0@nixpkgs.nixlore.dev>
In-Reply-To: <548124@nixpkgs.nixlore.dev>
References: <548124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548124/commits/1e09027010b05a8731b66dc39926e0a0e1fee905
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dscheck/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dscheck/default.nix b/pkgs/development/ocaml-modules/dscheck/default.nix
index 70bd80043c77..10bdfc44d3be 100644
--- a/pkgs/development/ocaml-modules/dscheck/default.nix
+++ b/pkgs/development/ocaml-modules/dscheck/default.nix
@@ -2,27 +2,20 @@
   lib,
   fetchurl,
   buildDunePackage,
-  containers,
-  oseq,
   alcotest,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "dscheck";
-  version = "0.5.0";
+  version = "0.6.0";
 
-  minimalOCamlVersion = "5.0";
+  minimalOCamlVersion = "5.2";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/dscheck/releases/download/${finalAttrs.version}/dscheck-${finalAttrs.version}.tbz";
-    hash = "sha256-9Rm2DmdvVeCkgAWCvkYdQTj94wmU7JkY8UI3fReIaG0=";
+    hash = "sha256-//li4+7Y1kWjU5V3uTUF1kLZr+M7KeJPkOZx03UOe6w=";
   };
 
-  propagatedBuildInputs = [
-    containers
-    oseq
-  ];
-
   doCheck = true;
   checkInputs = [ alcotest ];
 
