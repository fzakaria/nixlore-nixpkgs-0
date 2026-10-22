From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libgedit-amtk: 5.10.0 -> 5.11.0
Date: Thu, 22 Oct 2026 18:18:17 +0000
Message-ID: <577486.patch.b63aaab1754a@nixpkgs.nixlore.dev>
In-Reply-To: <577486@nixpkgs.nixlore.dev>
References: <577486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577486/commits/b63aaab1754a3485b35e00e876d3b75c0cfaab77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-amtk/-/compare/5.10.0...5.11.0
---
 pkgs/by-name/li/libgedit-amtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-amtk/package.nix b/pkgs/by-name/li/libgedit-amtk/package.nix
index 48239b0ef25b..dbb58cae80b3 100644
--- a/pkgs/by-name/li/libgedit-amtk/package.nix
+++ b/pkgs/by-name/li/libgedit-amtk/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-amtk";
-  version = "5.10.0";
+  version = "5.11.0";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "libgedit-amtk";
     tag = finalAttrs.version;
     forceFetchGit = true; # To avoid occasional 501 failures.
-    hash = "sha256-wA5KRA1qWJzw5JRXQL/kP2BgCQiNhf6aIe6RppBEH90=";
+    hash = "sha256-zn0ZE1qp8akVNxP4Bi8Yo2menaEYl/czoRHeMi8WpxU=";
   };
 
   strictDeps = true;
