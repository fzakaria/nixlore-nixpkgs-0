From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_029/100]_tinysparql:_3.11.0_=E2=86=92_3.11.1?=
Date: Fri, 08 May 2026 06:28:21 +0000
Message-ID: <517946.patch.030774f0831d@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946/commits/030774f0831d7a29d497fa5a41ec3b774ba6ab35
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/tinysparql/-/compare/3.11.0...3.11.1
---
 pkgs/by-name/ti/tinysparql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index ef5ebcaae69e..25e5d9aaa0f0 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinysparql";
-  version = "3.11.0";
+  version = "3.11.1";
 
   outputs = [
     "out"
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     url =
       with finalAttrs;
       "mirror://gnome/sources/tinysparql/${lib.versions.majorMinor version}/tinysparql-${version}.tar.xz";
-    hash = "sha256-AR51ilPzERKoxFcA/WA5rlVhfw2scBGdnt2vwDz2j+U=";
+    hash = "sha256-z9RgIe4VFK1DXnFPeqHsenh8f1FqlPTHQ4iX7j1uyh4=";
   };
 
   strictDeps = true;
