From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_085/100]_tinysparql:_3.10.1_=E2=86=92_3.11.0?=
Date: Thu, 19 Mar 2026 11:27:09 +0000
Message-ID: <501286.patch.3f2855367f6d@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/3f2855367f6d66d6d8e649591763cd73a30eff90
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/tinysparql/-/compare/3.10.1...3.11.0
---
 pkgs/by-name/ti/tinysparql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 88d9f88f13f3..ef5ebcaae69e 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinysparql";
-  version = "3.10.1";
+  version = "3.11.0";
 
   outputs = [
     "out"
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     url =
       with finalAttrs;
       "mirror://gnome/sources/tinysparql/${lib.versions.majorMinor version}/tinysparql-${version}.tar.xz";
-    hash = "sha256-Wn8+eJ22ZxpVDtYoDtT2CmC+p3No2pK+aNx9jX4jAmU=";
+    hash = "sha256-AR51ilPzERKoxFcA/WA5rlVhfw2scBGdnt2vwDz2j+U=";
   };
 
   strictDeps = true;
