From: "diredocks" <26994007+diredocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.9.1 -> 0.9.2, with build fixup patch
Date: Wed, 05 Nov 2025 05:56:34 +0000
Message-ID: <458734.patch.aee483d465e4@nixpkgs.nixlore.dev>
In-Reply-To: <458734@nixpkgs.nixlore.dev>
References: <458734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458734/commits/aee483d465e4a3999796e249e6d27037eaa8d90b
X-GitHub-Login: diredocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 3f10ba5aaf4d..4c65acf2f046 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "ludouzi";
     repo = "fooyin";
     tag = "v" + finalAttrs.version;
-    hash = "sha256-549AtdldAPFengQsVXMnZI0mVzUwgKgUKAfR0Ro3s2I=";
+    hash = "sha256-sQ1zsQ/6OHGPkofiKhusCrpW2XnO+PpMvH1M2OG5Huw=";
   };
 
   buildInputs = [
@@ -73,9 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Remove after next release
   patches = [
     (fetchpatch {
-      name = "multi-track-fix.patch";
-      url = "https://github.com/fooyin/fooyin/commit/cffe88058e96c44e563e927d8a4a903e28246020.patch";
-      hash = "sha256-qNAR3xHZHzI/4RCWKzBbv1mX39xs7KMo/TpaDUYvSvc=";
+      name = "add-missing-header.patch";
+      url = "https://github.com/fooyin/fooyin/commit/7b171c0da2b9289468696424fe51f76e1c365bb5.patch";
+      hash = "sha256-Uvggz2F6DuWYAg20qi8uHkshzCnTLrchambQ/yDyIfA=";
     })
   ];
 
