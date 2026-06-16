From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_11/17]_nautilus:_50.1_=E2=86=92_50.2.2?=
Date: Tue, 16 Jun 2026 18:22:00 +0000
Message-ID: <532400.patch.daab3ecb00ba@nixpkgs.nixlore.dev>
In-Reply-To: <532400@nixpkgs.nixlore.dev>
References: <532400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532400/commits/daab3ecb00ba400a797c28b51581ce890c3f27f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/nautilus/-/compare/50.1...50.2.2
(cherry picked from commit 250bde9c3c8e65a5a4570ba5512da5e4dd105f76)
---
 pkgs/by-name/na/nautilus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index d535f9081431..d210135a1d87 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -44,7 +44,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "50.1";
+  version = "50.2.2";
 
   outputs = [
     "out"
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1ieTuWWXcbZqa24FK1Iin4aN2+wTiKC2ae7wvSESEu4=";
+    hash = "sha256-4eKF7930LtMN2lsp9/jSQtq0vBQJqQVIY7NnutSzTVo=";
   };
 
   patches = [
