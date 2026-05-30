From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-unwrapped-2_2: drop pcre
Date: Sat, 30 May 2026 13:47:29 +0000
Message-ID: <525960.patch.d3b50679e473@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960/commits/d3b50679e4735f559cbbb03232d876477e322bb6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-2_2/package.nix           | 2 --
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/nim-2_2/package.nix b/pkgs/by-name/ni/nim-2_2/package.nix
index 350d235887b9..d25aa928a7bd 100644
--- a/pkgs/by-name/ni/nim-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-2_2/package.nix
@@ -7,7 +7,6 @@
   darwin,
   makeWrapper,
   openssl,
-  pcre,
   nim-unwrapped-2_2 ? buildPackages.nim-unwrapped-2_2,
 }:
 
@@ -93,7 +92,6 @@ let
         "--prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
             openssl
-            pcre
           ]
         }"
         # These libraries may be referred to by the standard library.
diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index 6a3c02fe4485..837a32525064 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -6,7 +6,6 @@
   fetchurl,
   boehmgc,
   openssl,
-  pcre,
   readline,
   sqlite,
   darwin,
@@ -24,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boehmgc
     openssl
-    pcre
     readline
     sqlite
   ];
