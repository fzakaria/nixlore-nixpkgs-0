From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-11-26 -> 1.21.1-unstable-2025-12-03
Date: Thu, 04 Dec 2025 04:54:26 +0000
Message-ID: <467727.patch.dc6dfe2c2a96@nixpkgs.nixlore.dev>
In-Reply-To: <467727@nixpkgs.nixlore.dev>
References: <467727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467727/commits/dc6dfe2c2a96a54a84cd91e2a8c56742cfdc2c13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index a29f4bb6d704..f2eb381cec8d 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-11-26";
+  version = "1.21.1-unstable-2025-12-03";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "d73981aece2544ee05685dccaf5a71b533fabb44";
-    hash = "sha256-xhq8VRXdC6wPlViTHxI3fPcgE8gYvzcZTC2zN1b0DXo=";
+    rev = "64f936d5dfbce7e1d6dd719848caaa0a56125a95";
+    hash = "sha256-nnqBRQ1A4o9OipcLQ3TUWrjNKakesjTJbB0nzgRzrWE=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
