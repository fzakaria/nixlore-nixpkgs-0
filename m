From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-10-28 -> 1.21.1-unstable-2025-10-29
Date: Fri, 31 Oct 2025 18:32:57 +0000
Message-ID: <457323.patch.ba9424227b9a@nixpkgs.nixlore.dev>
In-Reply-To: <457323@nixpkgs.nixlore.dev>
References: <457323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457323/commits/ba9424227b9aa7c72e51bdc999459184698bc93c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index e067b5764229..106b0c87069e 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-10-28";
+  version = "1.21.1-unstable-2025-10-29";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "0336e2987c3e671298af8c2817ec17aa67e98065";
-    hash = "sha256-janNModKaSeKuGd+zeJrJlowNAR97/hrUbj5TGlpV7I=";
+    rev = "fde35ff003a610eca04db0e11fb81e8dfee8a681";
+    hash = "sha256-wDdqP+EgZqAx+44oy/2x36ZuDJPbTSiiztAISbaVi3o=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
