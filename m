From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expr: 1.17.8 -> 1.18.1
Date: Sun, 22 Nov 2026 01:22:56 +0000
Message-ID: <591550.patch.06bacab9685b@nixpkgs.nixlore.dev>
In-Reply-To: <591550@nixpkgs.nixlore.dev>
References: <591550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591550/commits/06bacab9685be1f5daab416ebec487a8675d1c2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/expr/package.nix b/pkgs/by-name/ex/expr/package.nix
index d5946f09c988..b300d720f012 100644
--- a/pkgs/by-name/ex/expr/package.nix
+++ b/pkgs/by-name/ex/expr/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "expr";
-  version = "1.17.8";
+  version = "1.18.1";
 
   src = fetchFromGitHub {
     owner = "expr-lang";
     repo = "expr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MJM7ezZtSdDaUewNGACOKvWc+ZOPVScTuW+d6n1K5jo=";
+    hash = "sha256-nwMtxTQoOAAAZMybppnqULyiCXf+YZ932K0qVlfFfbo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/repl";
 
-  vendorHash = "sha256-GH7rn0q/YuGBx0rrfHa2EMCsynQ3Pgtz1yDsD/NIKsU=";
+  vendorHash = "sha256-MeWCuQiVcT1Rb6jH3JOo6muMbctqligKFbrvc1p4pXk=";
 
   ldflags = [
     "-s"
