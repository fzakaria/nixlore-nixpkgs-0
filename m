From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ctypes: update project link from ocamllabs to yallop
Date: Wed, 23 Sep 2026 09:29:56 +0000
Message-ID: <566124.patch.218ba45e32cb@nixpkgs.nixlore.dev>
In-Reply-To: <566124@nixpkgs.nixlore.dev>
References: <566124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566124/commits/218ba45e32cb092212e90c975fe4c90367d77f28
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project has been moved from the GitHub account "ocamllabs"
to "yallop" a long time ago.

There is still an HTTP redirect:

https://github.com/ocamllabs/ocaml-ctypes -> https://github.com/yallop/ocaml-ctypes

which is why the Nix build still works, but we should not rely on it.
---
 pkgs/development/ocaml-modules/ctypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ctypes/default.nix b/pkgs/development/ocaml-modules/ctypes/default.nix
index 0b6ef25b89fb..27068fa2c314 100644
--- a/pkgs/development/ocaml-modules/ctypes/default.nix
+++ b/pkgs/development/ocaml-modules/ctypes/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
   version = "0.24.0";
 
   src = fetchFromGitHub {
-    owner = "ocamllabs";
+    owner = "yallop";
     repo = "ocaml-ctypes";
     rev = finalAttrs.version;
     hash = "sha256-Wlpk+/MSWmnIRsJfVQMTCYDRixuqLzDpdFNpkQyscA8=";
@@ -31,7 +31,7 @@ buildDunePackage (finalAttrs: {
   checkInputs = [ ounit2 ];
 
   meta = {
-    homepage = "https://github.com/ocamllabs/ocaml-ctypes";
+    homepage = "https://github.com/yallop/ocaml-ctypes";
     description = "Library for binding to C libraries using pure OCaml";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ericbmerritt ];
