From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] collada-dom: adopt + clean
Date: Wed, 08 Oct 2025 08:24:39 +0000
Message-ID: <449818.patch.34ccbd4ad0da@nixpkgs.nixlore.dev>
In-Reply-To: <449818@nixpkgs.nixlore.dev>
References: <449818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449818/commits/34ccbd4ad0da1200a780bbc00d82b3c9d7c28c29
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collada-dom/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index 363f2b3950ef..4b2c56122f12 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -36,11 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
-  cmakeFlags = [
-    # See https://github.com/NixOS/nixpkgs/issues/445447
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
-  ];
-
   meta = {
     description = "API that provides a C++ object representation of a COLLADA XML instance document";
     longDescription = "This is a fork of [rdiankov/collada-dom](https://github.com/rdiankov/collada-dom) which has been unmaintained for six years.";
@@ -50,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       sigmasquadron
       marius851000
+      nim65s
     ];
     platforms = lib.platforms.all;
 
