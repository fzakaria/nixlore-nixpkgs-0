From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] fatou: 0.26.1 -> 0.28.0
Date: Wed, 09 Dec 2026 16:42:34 +0000
Message-ID: <599916.patch.f4ab4a46c3f9@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/f4ab4a46c3f9751647d335371821f0bcf711554d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index b46ec6a78d34..705414393d59 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.26.1";
+  version = "0.28.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SQa7bm9H6vsMu91vaXNUgBdU0GFACTYBFd/s8Kfa1eI=";
+    hash = "sha256-+xJ4adebahJvsXspIg4DLWmjlA3ZDIGKKNzq5QRSlok=";
   };
 
-  cargoHash = "sha256-iCvN+qdbeYmFKY3Yi+dMLoar47bDNRi8MG2huWuVdcA=";
+  cargoHash = "sha256-RjpKbUR79DwqiVq5Zp9n4xS07DGFYsFRro9Lzxz2Jco=";
 
   nativeBuildInputs = [
     installShellFiles
