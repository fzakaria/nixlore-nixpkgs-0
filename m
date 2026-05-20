From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gtk-gnutella: 1.2.2 -> 1.3.1
Date: Wed, 20 May 2026 23:59:42 +0000
Message-ID: <522424.patch.188fe4bc87d6@nixpkgs.nixlore.dev>
In-Reply-To: <522424@nixpkgs.nixlore.dev>
References: <522424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522424/commits/188fe4bc87d6fe5ba1854ec6d5bb2c06ab41b98f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gtk-gnutella/gtk-gnutella/compare/v1.2.2...v1.3.1

Changelog: https://raw.githubusercontent.com/gtk-gnutella/gtk-gnutella/v1.3.1/ChangeLog
---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index 3755b8d61c48..c067a96fcbc1 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk-gnutella";
-  version = "1.2.2";
+  version = "1.3.1";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gtk-gnutella";
     repo = "gtk-gnutella";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LbSUdU+a9G8qL7gCZVJQ6UQMATpOMtktY6FeOkUuaYI=";
+    hash = "sha256-xVVmPcXIc5RN1j9PYqHaqllKp+8UQ8S2LU0z23QngFs=";
   };
 
   nativeBuildInputs = [
