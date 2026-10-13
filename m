From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.22.0 -> 0.23.0
Date: Tue, 13 Oct 2026 02:22:26 +0000
Message-ID: <573450.patch.004ee430c4dc@nixpkgs.nixlore.dev>
In-Reply-To: <573450@nixpkgs.nixlore.dev>
References: <573450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573450/commits/004ee430c4dc2843fbc67bbd987ae99cd10d732e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index c2856e9f71ef..ee632adf6a02 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.22.0";
+  version = "0.23.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U26fCZQHlAbvRoRWg52ig3z31Peqb1Qj32+A7THcjWI=";
+    hash = "sha256-GXSCwGFxgxo19I4X5yMKhtH1oT4I67VpEBGaeTU3x0M=";
   };
 
-  cargoHash = "sha256-AXspI/jIFPiXSL0plhBLUm7waknj7eCuyhK1YEhFWIg=";
+  cargoHash = "sha256-vChahCDi74Jkz2B8wEH7CpH7vFMX6iquDX5b3xtFJS4=";
 
   nativeBuildInputs = [
     installShellFiles
