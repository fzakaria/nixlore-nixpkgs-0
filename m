From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: 2026.9.28 -> 2026.11.30
Date: Tue, 08 Dec 2026 15:54:57 +0000
Message-ID: <599413.patch.6270f210fc35@nixpkgs.nixlore.dev>
In-Reply-To: <599413@nixpkgs.nixlore.dev>
References: <599413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599413/commits/6270f210fc351ceb4d210931b3ce4951046d5735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tuxera/ntfs-3g/releases/tag/2026.11.23
https://github.com/tuxera/ntfs-3g/releases/tag/2026.11.30

The exception of `-Wno-error=incompatible-pointer-types` is needed to
make it compiling.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 84fc18dee30a1b06d82037145586f6b5235cfa7e)
---
 pkgs/by-name/nt/ntfs3g/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 05fa5f69138f..45c030fa623e 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntfs3g";
-  version = "2026.9.28";
+  version = "2026.11.30";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tuxera";
     repo = "ntfs-3g";
     tag = finalAttrs.version;
-    hash = "sha256-KdduTZ3NUDfkcJijTvMadhaKqSYTITAn8KtSTMFkQVg=";
+    hash = "sha256-Tlc6iwiFeiNAEftjaHZChI1rkW/J/6nzCckYNCL68fY=";
   };
 
   buildInputs = [
