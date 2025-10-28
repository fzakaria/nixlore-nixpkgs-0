From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-10-20 -> 1.21.1-unstable-2025-10-28
Date: Tue, 28 Oct 2025 16:31:55 +0000
Message-ID: <456490.patch.7a1b8b4c3b19@nixpkgs.nixlore.dev>
In-Reply-To: <456490@nixpkgs.nixlore.dev>
References: <456490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456490/commits/7a1b8b4c3b19e33a33faa320e575c793097f81b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 3919d76f122c..e067b5764229 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-10-20";
+  version = "1.21.1-unstable-2025-10-28";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "c8f088d4e11a1dedda4829c4be1bb1b14e9da016";
-    hash = "sha256-rNs9KIxK8Q6imv1h7qVE516JccYHNzLUWJrv6sKGRWo=";
+    rev = "0336e2987c3e671298af8c2817ec17aa67e98065";
+    hash = "sha256-janNModKaSeKuGd+zeJrJlowNAR97/hrUbj5TGlpV7I=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
