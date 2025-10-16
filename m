From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-10-09 -> 1.21.1-unstable-2025-10-16
Date: Thu, 16 Oct 2025 17:10:11 +0000
Message-ID: <452651.patch.b7efe648b32d@nixpkgs.nixlore.dev>
In-Reply-To: <452651@nixpkgs.nixlore.dev>
References: <452651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452651/commits/b7efe648b32d15325624b5212e2e5a9ae58749af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 647090889eb1..89299e2ef688 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-10-09";
+  version = "1.21.1-unstable-2025-10-16";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "1cc1f1cd4f06e297552b3cf15d43ee23f5fa1ce2";
-    hash = "sha256-h316o/6hg6x9RWt760UXa39hArkjc0AyKS/he6OKhoA=";
+    rev = "c1badf71ca22f94277873ebc6171bfa41a50e378";
+    hash = "sha256-emPO4DRVr/rQZgr+Tnvg3+oijhh9IzG1TH0BWu96oBY=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
