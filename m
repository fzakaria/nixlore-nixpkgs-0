From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nixtamal:_2.2.0_=E2=86=92_2.2.1?=
Date: Sat, 24 Oct 2026 04:21:09 +0000
Message-ID: <578162.patch.dd0d9c67f2f6@nixpkgs.nixlore.dev>
In-Reply-To: <578162@nixpkgs.nixlore.dev>
References: <578162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578162/commits/dd0d9c67f2f6859f42628be04130c4901cc1c7da
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixtamal.toast.al/changelog/#2.2.1
---
 pkgs/by-name/ni/nixtamal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index ed2d54045588..18b3d22d443a 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -22,7 +22,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "2.2.0";
+  version = "2.2.1";
   release_year = 2026;
 
   minimalOCamlVersion = "5.3";
@@ -31,7 +31,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-poqFE1I6Bm/F77ziBjvfNaJxao8Q3wIHOEayEUX0bfw=";
+    hash = "sha256-B6FXqBJUBxcG/cjj7jscVxiqBaQh6IMAQ5d+LD1qb14=";
   };
 
   outputs = [
