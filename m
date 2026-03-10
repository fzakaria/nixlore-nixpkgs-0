From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2026-01-30 -> 2.0.0-unstable-2026-03-09
Date: Tue, 10 Mar 2026 02:36:20 +0000
Message-ID: <498429.patch.2af16981efea@nixpkgs.nixlore.dev>
In-Reply-To: <498429@nixpkgs.nixlore.dev>
References: <498429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498429/commits/2af16981efeaa515a26f5af7e0e1cd6fc5fccefa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 3c1f51218ed5..fc22089bba40 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2026-01-30";
+  version = "2.0.0-unstable-2026-03-09";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "74e0551ac2f66760430e69407a4f7ed0dfe9feab";
-    hash = "sha256-7Guts4js1pM/Vse58XCjr7K8qHbJU5oiFFuqojwXTC4=";
+    rev = "e180aa85e60bdb9c8d9da4fc557a8752705644ba";
+    hash = "sha256-aACUMGEmmbGBcu22MjEc2mMjJ3i4y7DF8l2X9bwrzQg=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
