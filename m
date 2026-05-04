From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.recursive-pth-loader: set license
Date: Mon, 04 May 2026 13:07:00 +0000
Message-ID: <516506.patch.beab2cf395e5@nixpkgs.nixlore.dev>
In-Reply-To: <516506@nixpkgs.nixlore.dev>
References: <516506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516506/commits/beab2cf395e54b6085768ef13c91b39852e029fa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code is part of nixpkgs so it should be under `MIT`
---
 .../python-modules/recursive-pth-loader/default.nix        | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/recursive-pth-loader/default.nix b/pkgs/development/python-modules/recursive-pth-loader/default.nix
index c5a21d488fcf..b379c6bfbc6e 100644
--- a/pkgs/development/python-modules/recursive-pth-loader/default.nix
+++ b/pkgs/development/python-modules/recursive-pth-loader/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, python }:
+{
+  lib,
+  stdenv,
+  python,
+}:
 
 stdenv.mkDerivation {
   pname = "python-recursive-pth-loader";
@@ -20,5 +24,6 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Enable recursive processing of pth files anywhere in sys.path";
+    license = lib.licenses.mit;
   };
 }
