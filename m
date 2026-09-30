From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs3g: 2026.9.18 -> 2026.9.28
Date: Wed, 30 Sep 2026 03:03:34 +0000
Message-ID: <568478.patch.7285ab686343@nixpkgs.nixlore.dev>
In-Reply-To: <568478@nixpkgs.nixlore.dev>
References: <568478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568478/commits/7285ab686343bedaf3ca7104e5b2291e910c1a0b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tuxera/ntfs-3g/releases/tag/2026.9.28
Diff: https://github.com/tuxera/ntfs-3g/compare/2026.9.18...2026.9.28
---
 pkgs/by-name/nt/ntfs3g/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 973b4c3e3048..05fa5f69138f 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntfs3g";
-  version = "2026.9.18";
+  version = "2026.9.28";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tuxera";
     repo = "ntfs-3g";
     tag = finalAttrs.version;
-    hash = "sha256-dTRJZikYfWgh8sHrgL7R0xhw/p00CME6gcpNi6VrVyA=";
+    hash = "sha256-KdduTZ3NUDfkcJijTvMadhaKqSYTITAn8KtSTMFkQVg=";
   };
 
   buildInputs = [
