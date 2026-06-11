From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl8Packages.vectcl: 0.3 -> 0.3.1
Date: Thu, 11 Jun 2026 03:04:47 +0000
Message-ID: <530579.patch.af2fee4f30f3@nixpkgs.nixlore.dev>
In-Reply-To: <530579@nixpkgs.nixlore.dev>
References: <530579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530579/commits/af2fee4f30f3d909e10edb4b4f99efd9ecfafba0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
index fbfde044f789..1469b4cd77c7 100644
--- a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
@@ -7,13 +7,13 @@
 
 mkTclDerivation rec {
   pname = "vectcl";
-  version = "0.3";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "auriocus";
     repo = "VecTcl";
     tag = "v${version}";
-    hash = "sha256-nPs16Jy6KMEdupWJNhgYqosuW5Dlpb/dxxTrLpRbYf0=";
+    hash = "sha256-h+v0CnxS4Br/px9FDd59t/ijAdAS4XhFBlYjaTgQ26k=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -std=gnu17";
