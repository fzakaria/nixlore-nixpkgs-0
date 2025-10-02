From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-09-18 -> 1.21.1-unstable-2025-10-01
Date: Thu, 02 Oct 2025 06:54:29 +0000
Message-ID: <447923.patch.bdf9fa5d78e0@nixpkgs.nixlore.dev>
In-Reply-To: <447923@nixpkgs.nixlore.dev>
References: <447923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447923/commits/bdf9fa5d78e0ec201d5e8cfc983ad6e0bd222e38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index f89b809d5b9f..497f3ff68090 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-09-18";
+  version = "1.21.1-unstable-2025-10-01";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "6464f2edb855274cd3e311eff0aa718935b3eef6";
-    hash = "sha256-K1BiZqthdkIbRiBHUYTu7aIJ8LJ1xpGmVCa255GkFmM=";
+    rev = "cf534975411051ea0ddcbea28347d8d643a36360";
+    hash = "sha256-B6lViDMH/VK+xdrDwaa1zIZUcfCF94hk+/UrdgVxk0c=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
