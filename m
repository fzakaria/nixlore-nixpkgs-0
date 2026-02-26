From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.earlybird:_1.3.4_=E2=86=92_1.3.5?=
Date: Thu, 26 Feb 2026 21:40:51 +0000
Message-ID: <494492.patch.f8fa92dbc19e@nixpkgs.nixlore.dev>
In-Reply-To: <494492@nixpkgs.nixlore.dev>
References: <494492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494492/commits/f8fa92dbc19e66d364827f39c3a76d5475f95a77
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/earlybird/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/earlybird/default.nix b/pkgs/development/ocaml-modules/earlybird/default.nix
index 0e9ee6d94c9d..d34201eb8414 100644
--- a/pkgs/development/ocaml-modules/earlybird/default.nix
+++ b/pkgs/development/ocaml-modules/earlybird/default.nix
@@ -21,7 +21,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "earlybird";
-  version = "1.3.4";
+  version = "1.3.5";
 
   minimalOCamlVersion = "4.12";
 
@@ -29,7 +29,7 @@ buildDunePackage (finalAttrs: {
     owner = "hackwaly";
     repo = "ocamlearlybird";
     tag = finalAttrs.version;
-    hash = "sha256-uwx8N4GDs7NT2fEmNlvdBe2cIZGVPQpoaiiKROFa+kk=";
+    hash = "sha256-QDRtuphOb02L75JyCF9K1NqvIdtWlfefeLG3HmJVHW4=";
   };
 
   nativeBuildInputs = [ menhir ];
@@ -56,6 +56,5 @@ buildDunePackage (finalAttrs: {
     description = "OCaml debug adapter";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.romildo ];
-    broken = ocaml.version == "4.14.3";
   };
 })
