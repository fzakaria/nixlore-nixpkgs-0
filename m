From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.21.0 -> 0.22.0
Date: Thu, 01 Oct 2026 17:44:59 +0000
Message-ID: <569103.patch.eef62621d73e@nixpkgs.nixlore.dev>
In-Reply-To: <569103@nixpkgs.nixlore.dev>
References: <569103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569103/commits/eef62621d73e6e7526d1fc2aa752cf8fa5106631
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index 5136ebf7a22c..c2856e9f71ef 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.21.0";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nf/hOUEKqdtAWD003ZQE8W+tGGiRjX+ZvNiqssEEeZE=";
+    hash = "sha256-U26fCZQHlAbvRoRWg52ig3z31Peqb1Qj32+A7THcjWI=";
   };
 
-  cargoHash = "sha256-o785a+4E0jn2DzTG5pgFGNUbyX0eZWfP1WExaghB4GU=";
+  cargoHash = "sha256-AXspI/jIFPiXSL0plhBLUm7waknj7eCuyhK1YEhFWIg=";
 
   nativeBuildInputs = [
     installShellFiles
