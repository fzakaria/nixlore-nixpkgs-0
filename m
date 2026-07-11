From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdb: 1.2.2 -> 1.2.3
Date: Sat, 11 Jul 2026 07:04:34 +0000
Message-ID: <540647.patch.fcd9d5b20b8b@nixpkgs.nixlore.dev>
In-Reply-To: <540647@nixpkgs.nixlore.dev>
References: <540647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540647/commits/fcd9d5b20b8b027c258722b1d4805149583eeb2c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.x.org/archives/xorg/2026-July/062258.html
---
 pkgs/by-name/xr/xrdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrdb/package.nix b/pkgs/by-name/xr/xrdb/package.nix
index fe508438601f..807bfd17fbef 100644
--- a/pkgs/by-name/xr/xrdb/package.nix
+++ b/pkgs/by-name/xr/xrdb/package.nix
@@ -13,7 +13,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xrdb";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xrdb";
     tag = "xrdb-${finalAttrs.version}";
-    hash = "sha256-XCi/E6tVaLYGRsMWJalCl1J8VIT4xV6KFuo+K//LQGY=";
+    hash = "sha256-dD9gYceg9RDfTIXBtMT/QFjoByu0cH/imBKAmSMM+7A=";
   };
 
   strictDeps = true;
