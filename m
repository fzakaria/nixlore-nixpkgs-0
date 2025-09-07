From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ne: unpin texinfo
Date: Sun, 07 Sep 2025 11:46:08 +0000
Message-ID: <440902.patch.434338b8d4db@nixpkgs.nixlore.dev>
In-Reply-To: <440902@nixpkgs.nixlore.dev>
References: <440902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440902/commits/434338b8d4dbc9dda9b9db3e0a8de71721c1cc88
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/ne/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/ne/package.nix b/pkgs/by-name/ne/ne/package.nix
index 5d253ac43900..fe98c81a2018 100644
--- a/pkgs/by-name/ne/ne/package.nix
+++ b/pkgs/by-name/ne/ne/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   ncurses,
-  texinfo6,
+  texinfo,
   texliveMedium,
   perl,
   ghostscript,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     texliveMedium
-    texinfo6
+    texinfo
     perl
     ghostscript
   ];
