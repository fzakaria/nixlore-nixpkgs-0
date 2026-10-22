From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libgedit-tepl: 6.14.0 -> 6.15.0
Date: Thu, 22 Oct 2026 18:18:16 +0000
Message-ID: <577486.patch.fab2c8ce1499@nixpkgs.nixlore.dev>
In-Reply-To: <577486@nixpkgs.nixlore.dev>
References: <577486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577486/commits/fab2c8ce149962efb42fdf2299412d181627b393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/libgedit-tepl/-/compare/6.14.0...6.15.0
---
 pkgs/by-name/li/libgedit-tepl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgedit-tepl/package.nix b/pkgs/by-name/li/libgedit-tepl/package.nix
index 498bb615e15c..f8c25025b64b 100644
--- a/pkgs/by-name/li/libgedit-tepl/package.nix
+++ b/pkgs/by-name/li/libgedit-tepl/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgedit-tepl";
-  version = "6.14.0";
+  version = "6.15.0";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gedit";
     repo = "libgedit-tepl";
     tag = finalAttrs.version;
-    hash = "sha256-KtmExJCEfa4c6alrtWOLNSKZUs65tZ7p9zcT9f8ZC+k=";
+    hash = "sha256-88iRi6qWsoIOFHIuMLSQEcz6sgCwVFLQUgpH0IsahDI=";
   };
 
   strictDeps = true;
