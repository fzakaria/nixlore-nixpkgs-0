From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aligator: switch to catch2
Date: Thu, 04 Dec 2025 06:54:49 +0000
Message-ID: <467748.patch.132efb3a0450@nixpkgs.nixlore.dev>
In-Reply-To: <467748@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748/commits/132efb3a0450b61884615e720d6df3b3b47e7a4a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aligator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 0fdd49972d1c..8535bd9c5161 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -21,7 +21,7 @@
   pinocchio,
 
   # checkInputs
-  catch2_3,
+  catch2,
   gbenchmark,
 }:
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   checkInputs = [
-    catch2_3
+    catch2
     gbenchmark
   ];
 
