From: "pmeinhold" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] scipopt-zimpl: 3.7.0 -> 3.7.1
Date: Fri, 12 Jun 2026 12:29:46 +0000
Message-ID: <531024.patch.e3656373447f@nixpkgs.nixlore.dev>
In-Reply-To: <531024@nixpkgs.nixlore.dev>
References: <531024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531024/commits/e3656373447f95f46b08748497993af944b68530
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-zimpl/package.nix | 24 ++++++-----------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
index c8f965653c42..cd69c823bbc3 100644
--- a/pkgs/by-name/sc/scipopt-zimpl/package.nix
+++ b/pkgs/by-name/sc/scipopt-zimpl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scipopt-zimpl";
-  version = "3.7.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "zimpl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ataepqBfdA7CgqPhbw+Xy7PC3VZTLcSrF2/xnFyx+YI=";
+    hash = "sha256-CUWLI12rH+NggQph+qWmWCTtbQubnhFKanuMlADLiHs=";
   };
 
   postPatch = ''
@@ -50,22 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://zimpl.zib.de/download/CHANGELOG.txt";
     description = "Zuse Institute Mathematical Programming Language";
     longDescription = ''
-      ZIMPL is a little language to translate the mathematical model of a
-      problem into a linear or (mixed-)integer mathematical program
-      expressed in .lp or .mps file format which can be read by a LP or MIP
-      solver.
-
-      If you use Zimpl for research and publish results, the best way
-      to refer to Zimpl is to cite my Ph.d. thesis:
-
-      @PHDTHESIS{Koch2004,
-         author      = "Thorsten Koch",
-         title       = "Rapid Mathematical Programming",
-         year        = "2004",
-         school      = "Technische {Universit\"at} Berlin",
-         url         = "http://www.zib.de/Publications/abstracts/ZR-04-58/",
-         note        = "ZIB-Report 04-58",
-      }
+      Zimpl is a little language to translate the mathematical model of a
+      problem into a linear or nonlinear (mixed-)integer mathematical
+      program expressed in .lp or .mps file format which can be read and
+      (hopefully) solved by a LP or MIP solver.
     '';
     license = lib.licenses.lgpl3Plus;
     homepage = "https://zimpl.zib.de";
