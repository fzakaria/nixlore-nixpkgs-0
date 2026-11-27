From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matio: 1.5.30 -> 1.6.0
Date: Fri, 27 Nov 2026 05:08:04 +0000
Message-ID: <593969.patch.f4a880345e24@nixpkgs.nixlore.dev>
In-Reply-To: <593969@nixpkgs.nixlore.dev>
References: <593969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593969/commits/f4a880345e2434668f755df18f5a42c07e0dff20
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/matio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
index d4c7b5943a06..445de952b7e6 100644
--- a/pkgs/by-name/ma/matio/package.nix
+++ b/pkgs/by-name/ma/matio/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matio";
-  version = "1.5.30";
+  version = "1.6.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/matio/matio-${finalAttrs.version}.tar.gz";
-    hash = "sha256-i9O5R3BC7MAN1xwEdi+lhGjhTMzDL9jGgmwtoei8MQc=";
+    url = "https://github.com/tbeu/matio/releases/download/v${finalAttrs.version}/matio-${finalAttrs.version}.tar.gz";
+    hash = "sha256-FIHcdOAdJJ6Q8GQzP5aTaf490R1sxpY+hjXFgapddxE=";
   };
 
   configureFlags = [ "ac_cv_va_copy=C99" ];
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://sourceforge.net/p/matio/news/";
+    changelog = "https://github.com/tbeu/matio/releases/tag/v${finalAttrs.version}";
     description = "C library for reading and writing Matlab MAT files";
     homepage = "https://matio.sourceforge.net/";
     license = lib.licenses.bsd2;
