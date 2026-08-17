From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberstrike: 1.1.15 -> 1.1.16
Date: Mon, 17 Aug 2026 02:16:07 +0000
Message-ID: <553499.patch.c1874079f4ee@nixpkgs.nixlore.dev>
In-Reply-To: <553499@nixpkgs.nixlore.dev>
References: <553499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553499/commits/c1874079f4ee6afa5b8f218bd1f1f183762fbb4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberstrike/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyberstrike/package.nix b/pkgs/by-name/cy/cyberstrike/package.nix
index 777d5301dea2..5e5ea2ff27a2 100644
--- a/pkgs/by-name/cy/cyberstrike/package.nix
+++ b/pkgs/by-name/cy/cyberstrike/package.nix
@@ -16,7 +16,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cyberstrike";
-  version = "1.1.15";
+  version = "1.1.16";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "CyberStrikeus";
     repo = "CyberStrike";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U1yYTFZCjF3z+161CL4xyxYwcWJh5zCbGAOm/ctACSs=";
+    hash = "sha256-PKA+qWtyh0aCvefClWVXX9nYW5+hu/ZdNCcBzHQUQBE=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required so fixed-output derivation does not retain store references
     dontFixup = true;
 
-    outputHash = "sha256-O5p/2+14dFt/gbONLVSvqPdNmLgQ8L+cUTGp81Rm0js=";
+    outputHash = "sha256-SydjB3kzq/5m69tUZMMEAqTcK0JZJgwq3/ajL6Gjvbs=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
