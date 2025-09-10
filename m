From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyorc: fix build
Date: Wed, 10 Sep 2025 19:55:41 +0000
Message-ID: <441867.patch.c054985555ee@nixpkgs.nixlore.dev>
In-Reply-To: <441867@nixpkgs.nixlore.dev>
References: <441867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441867/commits/c054985555eee791c246d3016ad868e2f7e8b9ba
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pin protobuf to version 31
---
 pkgs/development/python-modules/pyorc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index eeb3f9917c90..eaaa94f6a7cf 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     pkgs.lz4
-    pkgs.protobuf
+    pkgs.protobuf_31
     pkgs.snappy
     pkgs.zlib
     pkgs.zstd
