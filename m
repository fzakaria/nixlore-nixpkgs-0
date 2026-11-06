From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gjs: 1.90.0 -> 1.90.1
Date: Fri, 06 Nov 2026 15:38:49 +0000
Message-ID: <584057.patch.ae9e7654db45@nixpkgs.nixlore.dev>
In-Reply-To: <584057@nixpkgs.nixlore.dev>
References: <584057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584057/commits/ae9e7654db45a9782d0006cda9c32a9033c2dc82
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.90.0...1.90.1
---
 pkgs/by-name/gj/gjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index b1fc5931fbb8..66df42e871ca 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.90.0";
+  version = "1.90.1";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-R+nyKx1KyoQcbEkrRJtt4y/2gJchg+Jv57mKRcXD/uE=";
+    hash = "sha256-Bc6qgPSON4LlxEk4Vy+thj4CuMSmxVZXqZqoHbjOnvo=";
   };
 
   patches = [
