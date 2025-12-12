From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] nixos-icons: 0-unstable-2024-04-10 -> 0-unstable-2025-06-28
Date: Fri, 12 Dec 2025 22:23:55 +0000
Message-ID: <470269.patch.5e3cab94a085@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/5e3cab94a085c4b1336fcdac99b656c335499ef4
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes a hash mismatch in the source.

(cherry picked from commit 060be667b06a40f9382b0a258f5ed44749b56373)
---
 pkgs/by-name/ni/nixos-icons/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-icons/package.nix b/pkgs/by-name/ni/nixos-icons/package.nix
index 8a9ed3d40a84..66522596a6ef 100644
--- a/pkgs/by-name/ni/nixos-icons/package.nix
+++ b/pkgs/by-name/ni/nixos-icons/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixos-icons";
-  version = "0-unstable-2024-04-10";
+  version = "0-unstable-2025-06-28";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "nixos-artwork";
-    rev = "f84c13adae08e860a7c3f76ab3a9bef916d276cc";
-    hash = "sha256-lO/2dLGK2f9pzLHudRIs4PUcGUliy7kfyt9r4CbhbVg=";
+    rev = "9d2cdedd73d64a068214482902adea3d02783ba8";
+    hash = "sha256-//4BiRF1W5W2rEbw6MupiyDOjvcveqGtYjJ1mZfck9U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/icons";
@@ -30,11 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description = "Icons of the Nix logo, in Freedesktop Icon Directory Layout";
     homepage = "https://github.com/NixOS/nixos-artwork";
-    license = licenses.cc-by-40;
+    license = lib.licenses.cc-by-40;
     maintainers = [ ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
