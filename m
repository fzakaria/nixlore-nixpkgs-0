From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] azahr: switch to catch2
Date: Thu, 04 Dec 2025 06:54:50 +0000
Message-ID: <467748.patch.bdcbbb546d2a@nixpkgs.nixlore.dev>
In-Reply-To: <467748@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748/commits/bdcbbb546d2a804eb5698c2cc881f1c01753cf15
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 9f696c48b8a6..c8df70947b30 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -1,6 +1,6 @@
 {
   boost,
-  catch2_3,
+  catch2,
   cmake,
   cryptopp,
   cpp-jwt,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    catch2_3
+    catch2
     cryptopp
     cpp-jwt
     dynarmic
