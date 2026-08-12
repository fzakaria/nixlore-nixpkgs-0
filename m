From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.0.52 -> 0.0.53
Date: Wed, 12 Aug 2026 07:27:20 +0000
Message-ID: <551771.patch.322807d75b39@nixpkgs.nixlore.dev>
In-Reply-To: <551771@nixpkgs.nixlore.dev>
References: <551771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551771/commits/322807d75b39715c6f6391d12414d5ea9e7be57d
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zensical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
index 977c18b95d64..c2faa9a4773d 100644
--- a/pkgs/by-name/ze/zensical/package.nix
+++ b/pkgs/by-name/ze/zensical/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zensical";
-  version = "0.0.52";
+  version = "0.0.53";
   pyproject = true;
 
   # We fetch from PyPi, because GitHub repo does not contain all sources.
@@ -16,12 +16,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # We could combine sources, but then nix-update won't work.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-sRt53Ru32kwaUpPLxaL0OU2YC/K/HEwyYGK8Xdzyoug=";
+    hash = "sha256-YWctPmOJgitXOOCZgW28B0FuqE22fCsct+bql30uBNc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-oOplATUF3M624oI/f/VcyEzVwX+hEjqx40gVDV3RSLk=";
+    hash = "sha256-C7SoNZLGtd2Mjw8EAOF9O2nRt31rlDNFxn4VkYX5MWg=";
   };
 
   nativeBuildInputs = with rustPlatform; [
