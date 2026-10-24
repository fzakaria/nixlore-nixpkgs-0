From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: remove sqlite from build inputs
Date: Sat, 24 Oct 2026 04:21:30 +0000
Message-ID: <578163.patch.1d5b0d248fb6@nixpkgs.nixlore.dev>
In-Reply-To: <578163@nixpkgs.nixlore.dev>
References: <578163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578163/commits/1d5b0d248fb6b2e0c64e910377b7c1f09fc67c7e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorscan/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index f34100205caf..491cfaa7a1c7 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -9,7 +9,6 @@
   python3,
   boost,
   simde,
-  sqlite,
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    sqlite
   ]
   ++
     # FAT binaries on x86 linux can use SIMDe as fallback.
