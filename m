From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivemount: migrate to fuse3
Date: Sun, 31 May 2026 09:38:05 +0000
Message-ID: <526271.patch.bbb656bac38c@nixpkgs.nixlore.dev>
In-Reply-To: <526271@nixpkgs.nixlore.dev>
References: <526271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526271/commits/bbb656bac38c0d700d00cbc41a587d80e0d6732d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivemount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archivemount/package.nix b/pkgs/by-name/ar/archivemount/package.nix
index 3fe2ccec0c89..feebb2c9245b 100644
--- a/pkgs/by-name/ar/archivemount/package.nix
+++ b/pkgs/by-name/ar/archivemount/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromSourcehut,
   pkg-config,
-  fuse,
+  fuse3,
   libarchive,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    fuse
+    fuse3
     libarchive
   ];
 
