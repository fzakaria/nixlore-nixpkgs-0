From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2026-01-30 -> 2.0.0-unstable-2026-03-13
Date: Tue, 17 Mar 2026 22:36:11 +0000
Message-ID: <500853.patch.d81a60cc9148@nixpkgs.nixlore.dev>
In-Reply-To: <500853@nixpkgs.nixlore.dev>
References: <500853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500853/commits/d81a60cc91482551d52a7a30baa68d4ba4243f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 3c1f51218ed5..e733a52ac685 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2026-01-30";
+  version = "2.0.0-unstable-2026-03-13";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "74e0551ac2f66760430e69407a4f7ed0dfe9feab";
-    hash = "sha256-7Guts4js1pM/Vse58XCjr7K8qHbJU5oiFFuqojwXTC4=";
+    rev = "88d396719d71e8d5ab5b1e2662dcfae900041a82";
+    hash = "sha256-A8LrE66cyMuPVl7EtkFb9keyGa5e6QHngd/pt8R5QMQ=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
