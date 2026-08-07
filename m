From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libodb: 2.5.0 -> 2.6.0
Date: Fri, 07 Aug 2026 04:14:31 +0000
Message-ID: <550083.patch.f7557d2a0ae3@nixpkgs.nixlore.dev>
In-Reply-To: <550083@nixpkgs.nixlore.dev>
References: <550083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550083/commits/f7557d2a0ae34ed0f405077e15efe1b7dbc85faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libodb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libodb/package.nix b/pkgs/by-name/li/libodb/package.nix
index 90a42db2b0eb..726b422b62d7 100644
--- a/pkgs/by-name/li/libodb/package.nix
+++ b/pkgs/by-name/li/libodb/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libodb";
-  version = "2.5.0";
+  version = "2.6.0";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://pkg.cppget.org/1/stable/odb/libodb-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cAA4pzxsvq0BESmxUDC3zdP3NRC2h/LEUEgI30IwRBs=";
+    hash = "sha256-2+v3LVCzvCO22vt7JEIlLZ939Lq1Tic91JIgeASOfBo=";
   };
 
   nativeBuildInputs = [ build2 ];
