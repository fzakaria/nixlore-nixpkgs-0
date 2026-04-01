From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_libgedit-amtk:_5.9.2_=E2=86=92_5.10.0?=
Date: Wed, 01 Apr 2026 02:58:44 +0000
Message-ID: <505533.patch.3d078e0c9c00@nixpkgs.nixlore.dev>
In-Reply-To: <505533@nixpkgs.nixlore.dev>
References: <505533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505533/commits/3d078e0c9c00f2c041d57db67ecde46c05a769f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-amtk/-/compare/5.9.2...5.10.0
---
 pkgs/by-name/li/libgedit-amtk/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-amtk/package.nix b/pkgs/by-name/li/libgedit-amtk/package.nix
index 4301fb3f186d..48239b0ef25b 100644
--- a/pkgs/by-name/li/libgedit-amtk/package.nix
+++ b/pkgs/by-name/li/libgedit-amtk/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-amtk";
-  version = "5.9.2";
+  version = "5.10.0";
 
   outputs = [
     "out"
@@ -31,8 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     group = "World";
     owner = "gedit";
     repo = "libgedit-amtk";
-    rev = finalAttrs.version;
-    hash = "sha256-TpPiVIsHIBrRzDG2oBwtrIYB3CYEW6SRRVow9pe2XFs=";
+    tag = finalAttrs.version;
+    forceFetchGit = true; # To avoid occasional 501 failures.
+    hash = "sha256-wA5KRA1qWJzw5JRXQL/kP2BgCQiNhf6aIe6RppBEH90=";
   };
 
   strictDeps = true;
