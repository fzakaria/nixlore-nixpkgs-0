From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.jingoo:_1.5.2_=E2=86=92_1.5.4?=
Date: Mon, 13 Jul 2026 13:42:47 +0000
Message-ID: <541454.patch.180bb059891e@nixpkgs.nixlore.dev>
In-Reply-To: <541454@nixpkgs.nixlore.dev>
References: <541454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541454/commits/180bb059891edb2ec0fafdc0fc120a2525496267
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/jingoo/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jingoo/default.nix b/pkgs/development/ocaml-modules/jingoo/default.nix
index fdf296aa94b2..300ddf9e0945 100644
--- a/pkgs/development/ocaml-modules/jingoo/default.nix
+++ b/pkgs/development/ocaml-modules/jingoo/default.nix
@@ -3,7 +3,6 @@
   buildDunePackage,
   fetchFromGitHub,
   menhir,
-  ppxlib,
   ppx_deriving,
   re,
   uutf,
@@ -13,18 +12,17 @@
 
 buildDunePackage (finalAttrs: {
   pname = "jingoo";
-  version = "1.5.2";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "tategakibunko";
     repo = "jingoo";
     tag = finalAttrs.version;
-    hash = "sha256-1357XOYZseItCrIm/qNP46aL8tQyX8CFh77CBycL1ew=";
+    hash = "sha256-FltjCOGGztYm3tFqRkdWmNmopmC8DDhhmY0LqfYgh40=";
   };
 
   nativeBuildInputs = [ menhir ];
   propagatedBuildInputs = [
-    ppxlib
     ppx_deriving
     re
     uutf
