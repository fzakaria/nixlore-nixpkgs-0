From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlspectrumequalizer: 0.1.0 -> 0.1.1
Date: Sat, 03 Oct 2026 13:54:52 +0000
Message-ID: <569824.patch.dd34531aa7b0@nixpkgs.nixlore.dev>
In-Reply-To: <569824@nixpkgs.nixlore.dev>
References: <569824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569824/commits/dd34531aa7b052cf9ca9fd1b178ae22815dcd869
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlspectrumequalizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zlspectrumequalizer/package.nix b/pkgs/by-name/zl/zlspectrumequalizer/package.nix
index e60786db46b7..66c0111aa17f 100644
--- a/pkgs/by-name/zl/zlspectrumequalizer/package.nix
+++ b/pkgs/by-name/zl/zlspectrumequalizer/package.nix
@@ -39,7 +39,7 @@ assert lib.assertOneOf "simdTarget" simdTarget [
 ];
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlspectrumequalizer";
-  version = "0.1.0";
+  version = "0.1.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ZL-Audio";
     repo = "ZlSpectrumEqualizer";
     tag = finalAttrs.version;
-    hash = "sha256-h4GZlyWieE1LVDr+SC3k2uklrqh5r8KQywW0+Ksa27E=";
+    hash = "sha256-EF2UKC0PDH7OUxk+z6ohf1TwKVVG7O4HUSfirLYtGC8=";
     fetchSubmodules = true;
   };
 
