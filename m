From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gjs: 1.90.1 -> 1.90.2
Date: Thu, 10 Dec 2026 22:51:46 +0000
Message-ID: <600538.patch.cdbcbab2cd92@nixpkgs.nixlore.dev>
In-Reply-To: <600538@nixpkgs.nixlore.dev>
References: <600538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600538/commits/cdbcbab2cd926cd26ebccde1cac4d169f2d364fa
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.90.1...1.90.2
---
 pkgs/by-name/gj/gjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 66df42e871ca..61aec6c2dc64 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.90.1";
+  version = "1.90.2";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Bc6qgPSON4LlxEk4Vy+thj4CuMSmxVZXqZqoHbjOnvo=";
+    hash = "sha256-9SyOPUGFpkNt3kT58jEWhMmvp+topbKpjjNVNDum8mE=";
   };
 
   patches = [
