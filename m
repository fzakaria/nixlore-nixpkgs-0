From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grandperspective: 3.5.1 -> 3.6
Date: Tue, 28 Oct 2025 05:51:38 +0000
Message-ID: <456378.patch.f77063917bba@nixpkgs.nixlore.dev>
In-Reply-To: <456378@nixpkgs.nixlore.dev>
References: <456378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456378/commits/f77063917bba72965649d0ebc3c90a7765ca25c8
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grandperspective/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grandperspective/package.nix b/pkgs/by-name/gr/grandperspective/package.nix
index 6a9f812a12fe..f5edd1ca13b4 100644
--- a/pkgs/by-name/gr/grandperspective/package.nix
+++ b/pkgs/by-name/gr/grandperspective/package.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.5.1";
+  version = "3.6";
   pname = "grandperspective";
 
   src = fetchurl {
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/grandperspectiv/GrandPerspective-${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.dmg";
-    hash = "sha256-ZD6XUtsbwxHe3MYdCH9I/pYBCGgilPhhbYQChr0wCj4=";
+    hash = "sha256-DSdtaf5GN1PSIt8GTGrMUuaVI2C+ANKi78E1cxVrYTE=";
   };
 
   sourceRoot = "GrandPerspective.app";
