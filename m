From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-08-07 -> 1.21.1-unstable-2025-08-13
Date: Tue, 19 Aug 2025 22:00:48 +0000
Message-ID: <435111.patch.7b3b7fe2e3bf@nixpkgs.nixlore.dev>
In-Reply-To: <435111@nixpkgs.nixlore.dev>
References: <435111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435111/commits/7b3b7fe2e3bf201af731655cdd4b63d8dce3dc47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index fde3b9dbefdf..39b380d04f5c 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-08-07";
+  version = "1.21.1-unstable-2025-08-13";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "8460dc4e8ffc98db62377d1c5502d6aac40f5a64";
-    hash = "sha256-Xk1lbExR4dyiba4tF0Dm9/KtTVxc78Fs8gjmZU7pdpI=";
+    rev = "a53ec449327788e2015642bff21443d3a399c05b";
+    hash = "sha256-rcRWkuOgtHs6ZzcECbsVXCN+HS5cG/HlrVPP5+ZF+EM=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
