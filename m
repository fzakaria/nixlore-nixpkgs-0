From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydy: declare distutils dependency
Date: Sat, 14 Nov 2026 17:27:21 +0000
Message-ID: <588281.patch.fe1b7bfbe148@nixpkgs.nixlore.dev>
In-Reply-To: <588281@nixpkgs.nixlore.dev>
References: <588281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588281/commits/fe1b7bfbe148b65f9e4b7aa8ef97df03b59f6c1a
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
index dab2d5cfb14d..be60af7194c2 100644
--- a/pkgs/development/python-modules/pydy/default.nix
+++ b/pkgs/development/python-modules/pydy/default.nix
@@ -1,4 +1,5 @@
 {
+  distutils,
   lib,
   buildPythonPackage,
   fetchPypi,
@@ -27,6 +28,7 @@ buildPythonPackage (finalAttrs: {
     numpy
     scipy
     sympy
+    distutils
   ];
 
   nativeCheckInputs = [
