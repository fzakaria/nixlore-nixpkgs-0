From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_jasmin-compiler:_2026.03.2_=E2=86=92_2026.09.0?=
Date: Mon, 05 Oct 2026 05:12:57 +0000
Message-ID: <570384.patch.d4b01f7a2231@nixpkgs.nixlore.dev>
In-Reply-To: <570384@nixpkgs.nixlore.dev>
References: <570384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570384/commits/d4b01f7a2231702e14ebbd1cb7d8d397b29cf9c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3248c29fd3c6b1a122bb7082f4578d0b07a10ebb)
---
 pkgs/by-name/ja/jasmin-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jasmin-compiler/package.nix b/pkgs/by-name/ja/jasmin-compiler/package.nix
index cbf548afa515..5a1c116b1a97 100644
--- a/pkgs/by-name/ja/jasmin-compiler/package.nix
+++ b/pkgs/by-name/ja/jasmin-compiler/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasmin-compiler";
-  version = "2026.03.2";
+  version = "2026.09.0";
 
   src = fetchurl {
     url = "https://github.com/jasmin-lang/jasmin/releases/download/v${finalAttrs.version}/jasmin-compiler-v${finalAttrs.version}.tar.bz2";
-    hash = "sha256-vGUy7SefQaq2xzxlyNfoay54gBqIDbQRp+vSN1V0Lc4=";
+    hash = "sha256-Ef7Fce+597Okf+oyS04qaCieC3OyJI0jfszxObUhgZA=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
