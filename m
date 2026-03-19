From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_037/100]_gnome-online-accounts:_3.56.4_=E2=86=92_3.58.0?=
Date: Thu, 19 Mar 2026 11:26:21 +0000
Message-ID: <501286.patch.7c5f037fc97f@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/7c5f037fc97f6d78bf2a0e0b76f56f78f5ac5391
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-online-accounts/-/compare/3.56.4...3.58.0
---
 pkgs/by-name/gn/gnome-online-accounts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
index d0565a2e6477..af9ebb761030 100644
--- a/pkgs/by-name/gn/gnome-online-accounts/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-online-accounts";
-  version = "3.56.4";
+  version = "3.58.0";
 
   outputs = [
     "out"
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-online-accounts/${lib.versions.majorMinor finalAttrs.version}/gnome-online-accounts-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KoMeratF44quM+ginDyUTfoVId6cMUDTYCqSd8qhYbM=";
+    hash = "sha256-NE1N/5FJoa3EU5QXGT4ezML3bvQKwk4QTM9YByvlWZk=";
   };
 
   mesonFlags = [
