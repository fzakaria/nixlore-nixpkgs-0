From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kissfft: 131.1.0 -> unstable-2026-03-07
Date: Tue, 21 Apr 2026 03:12:42 +0000
Message-ID: <511963.patch.28af9e43ff06@nixpkgs.nixlore.dev>
In-Reply-To: <511963@nixpkgs.nixlore.dev>
References: <511963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511963/commits/28af9e43ff063db26b362e285a1141f1c36cc6fe
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kissfft/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kissfft/package.nix b/pkgs/by-name/ki/kissfft/package.nix
index 985ecb761996..261edc139d09 100644
--- a/pkgs/by-name/ki/kissfft/package.nix
+++ b/pkgs/by-name/ki/kissfft/package.nix
@@ -15,9 +15,9 @@
   llvmPackages,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "kissfft-${datatype}${lib.optionalString enableOpenmp "-openmp"}";
-  version = "131.1.0";
+  version = "0-unstable-2026-03-07";
 
   outputs = [
     "bin"
@@ -28,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mborgerding";
     repo = "kissfft";
-    rev = finalAttrs.version;
-    hash = "sha256-ukikTVnmKomKXTo6zc+PhpZzEkzXN2imFwZOYlfR3Pk=";
+    rev = "1e56ac81667d53363a8483a9e53afdbdf49ddfab";
+    hash = "sha256-7Jvt77w/hp/g+BtSIxEbZyAQHxDU11hbpKUq0BfuKrA=";
   };
 
   patches = [
@@ -83,4 +83,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-})
+}
