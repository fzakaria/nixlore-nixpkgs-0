From: "bentenjamin" <git@benten.8shield.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazarus: 4.4-0 -> 4.6-0
Date: Wed, 04 Mar 2026 17:29:04 +0000
Message-ID: <496619.patch.ae572364e31c@nixpkgs.nixlore.dev>
In-Reply-To: <496619@nixpkgs.nixlore.dev>
References: <496619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496619/commits/ae572364e31c159ce16f7e036bc96fd343528886
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/lazarus.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 96e8b93a0951..81a887e2f228 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -27,7 +27,7 @@
 #  1. the build date is embedded in the binary through `$I %DATE%` - we should dump that
 
 let
-  version = "4.4-0";
+  version = "4.6-0";
 
   # as of 2.0.10 a suffix is being added. That may or may not disappear and then
   # come back, so just leave this here.
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/lazarus/Lazarus%20Zip%20_%20GZip/Lazarus%20${majorMinorPatch version}/lazarus-${version}.tar.gz";
-    hash = "sha256-GQ7ce3p7GEMFAslkpF399UGP8Wu8rVwEQjszoJ0izAY=";
+    hash = "sha256-MHGuGA/6PCYhaaY7by1X2qbx/r48hK6Nn5A8CGwaAlo=";
   };
 
   postPatch = ''
