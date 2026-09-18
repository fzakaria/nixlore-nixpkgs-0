From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 36.1 -> 36.2
Date: Fri, 18 Sep 2026 08:12:01 +0000
Message-ID: <564481.patch.913b78ec5caf@nixpkgs.nixlore.dev>
In-Reply-To: <564481@nixpkgs.nixlore.dev>
References: <564481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564481/commits/913b78ec5caf32ddd6ddee30f12bdbb5c8656a84
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v36.1...v36.2

Changelog: https://github.com/protocolbuffers/protobuf/releases/tag/v36.2
---
 pkgs/development/libraries/protobuf/36.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/7.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/36.nix b/pkgs/development/libraries/protobuf/36.nix
index 0be0c9a8404e..0648e9656537 100644
--- a/pkgs/development/libraries/protobuf/36.nix
+++ b/pkgs/development/libraries/protobuf/36.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "36.1";
-    hash = "sha256-SB17YwMdkCp4jPcX5Csf13IUGVNLaqwH5YJXugAeqMY=";
+    version = "36.2";
+    hash = "sha256-sY9Pmy6KMJ5k/GdQSAF7vsviLJYPaArMKJ3deb++0wM=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
index 7ba3647f3087..fd0a3a0d8796 100644
--- a/pkgs/development/python-modules/protobuf/7.nix
+++ b/pkgs/development/python-modules/protobuf/7.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf";
-  version = "7.36.1";
+  version = "7.36.2";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-0PZHDwziuE4/6uotS4FjeLN7pNSqCKJ0MFNz3pPi1SQ=";
+    hash = "sha256-SX0EY/8zFmgdpsC56NBstGXWGrzgC2E6tCImF1ZE0bs=";
   };
 
   build-system = [ setuptools ];
