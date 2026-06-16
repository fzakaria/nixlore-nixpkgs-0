From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/17]_gdm:_50.0_=E2=86=92_50.1?=
Date: Tue, 16 Jun 2026 18:21:51 +0000
Message-ID: <532400.patch.fd82477190db@nixpkgs.nixlore.dev>
In-Reply-To: <532400@nixpkgs.nixlore.dev>
References: <532400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532400/commits/fd82477190dbec446f3ae038b117c38b884c7859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdm/-/compare/50.0...50.1
(cherry picked from commit 99728d9ec3c9cce625edb0e447ecd1dbe1087eb3)
---
 pkgs/by-name/gd/gdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index a84f733c3345..6495cdc457d8 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -44,7 +44,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdm";
-  version = "50.0";
+  version = "50.1";
 
   outputs = [
     "out"
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZG9T1o8tLRRxRv+uuFBH3ti4E9yxwQTY8Ow2ymCetb8=";
+    hash = "sha256-dwFZNzUSGSQQ9BK10MRnjsFXPxrks5yB/nWGH+iJAXQ=";
   };
 
   mesonFlags = [
