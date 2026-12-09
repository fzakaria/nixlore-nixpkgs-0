From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filesender: 3.15 -> 3.16
Date: Wed, 09 Dec 2026 21:53:48 +0000
Message-ID: <600040.patch.95fd3c72ff9a@nixpkgs.nixlore.dev>
In-Reply-To: <600040@nixpkgs.nixlore.dev>
References: <600040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600040/commits/95fd3c72ff9aa99df6eae0afc3caf33e8391cf61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filesender/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
index 290080bd7708..88f8bb4d967e 100644
--- a/pkgs/by-name/fi/filesender/package.nix
+++ b/pkgs/by-name/fi/filesender/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "filesender";
-  version = "3.15";
+  version = "3.16";
 
   src = fetchFromGitHub {
     owner = "filesender";
     repo = "filesender";
     tag = finalAttrs.version;
-    hash = "sha256-IK8r0wqP2tEo1gtH4fPF5/hfXtR7rSwVUJ/Yci98kiY=";
+    hash = "sha256-MbvRZoNZ8uvo85H3rWtyXAR4CGN7dK+xDAxmUsLPG3w=";
   };
 
   patches = [
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "filesender-oidc";
       inherit (finalAttrs) version;
       src = "${finalAttrs.src}/optional-dependencies/oidc";
-      vendorHash = "sha256-0ovOcWxzieEffmrhdC3P5Xh395G629cbfB2GbXgoU8M=";
+      vendorHash = "sha256-Th76eRN7k1IaF71OKJCg19LIr3AMJ9rYbgdQqdkvEFU=";
       composerStrictValidation = false;
     };
     tests = {
