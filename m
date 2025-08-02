From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-07-24 -> 1.21.1-unstable-2025-07-30
Date: Sat, 02 Aug 2025 16:40:34 +0000
Message-ID: <430414.patch.c13aeeb498c0@nixpkgs.nixlore.dev>
In-Reply-To: <430414@nixpkgs.nixlore.dev>
References: <430414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430414/commits/c13aeeb498c0fc50112e37bbd4ede81a24452ac2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index a4a8347d6bd7..0e17b4112041 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-07-24";
+  version = "1.21.1-unstable-2025-07-30";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "e3a6e9230c4e513e6a529427d71a714849b6f788";
-    hash = "sha256-/09YxHQGbSdiLwhxOIWh2lPPabTL9QQsOUYpo8zp2f0=";
+    rev = "f7a1e9ef8e1dc22ebded786507b872a45e3fb05d";
+    hash = "sha256-dNnZH6ENxx3K2lAIE0B8mLjOo05D/TBguarrGrxXozc=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
