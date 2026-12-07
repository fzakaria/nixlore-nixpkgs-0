From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: 3.0.4 -> 3.0.6
Date: Mon, 07 Dec 2026 12:14:47 +0000
Message-ID: <598734.patch.227ac5bb747c@nixpkgs.nixlore.dev>
In-Reply-To: <598734@nixpkgs.nixlore.dev>
References: <598734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598734/commits/227ac5bb747cd93223671f4272a88edb21cf5519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyxel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index 598582964a79..e7aa3b6d0783 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyxel";
-  version = "3.0.4";
+  version = "3.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitao";
     repo = "pyxel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQtHcws7vUM4ZIiVeN7H6+TCeHuCwzGzhjtiXwEN1w0=";
+    hash = "sha256-WWbaJHTdD8OccZ9UmLydxMOEdtN982E7E20YratsM20=";
   };
 
   cargoRoot = "crates";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       version
       cargoRoot
       ;
-    hash = "sha256-q4lL3PtELEHkNbycxzjm6VbDrTWCHsXTzDghpuvtMTk=";
+    hash = "sha256-rLDhAdTuQcM1qK7bPAOVCswDaxsYNSAsh7191eU5wXY=";
   };
 
   buildAndTestSubdir = "python";
