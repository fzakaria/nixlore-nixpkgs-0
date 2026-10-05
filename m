From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformer-engine: 2.19 -> 2.20.2
Date: Mon, 05 Oct 2026 21:49:12 +0000
Message-ID: <570641.patch.2b548eaed091@nixpkgs.nixlore.dev>
In-Reply-To: <570641@nixpkgs.nixlore.dev>
References: <570641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570641/commits/2b548eaed091d54500db58db2c7ee82b82ebe3d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/TransformerEngine/compare/v2.19...v2.20.2

Changelog: https://github.com/NVIDIA/TransformerEngine/releases/tag/v2.20.2
---
 .../development/python-modules/transformer-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 55ae05ca3229..150a76674106 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -86,7 +86,7 @@ let
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
   pname = "transformer-engine";
-  version = "2.19";
+  version = "2.20.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -96,7 +96,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Their CMakeLists.txt does not easily let us inject dependencies
     fetchSubmodules = true;
-    hash = "sha256-CPGw1gHTW/nA8V2aZ5YOqgnAMostlbnvlOHA5uno0HM=";
+    hash = "sha256-YXo0LIq13HNVrYa19npDoLRrB2NY4IjZb3E+asblBnQ=";
   };
 
   patches = optionals cudaSupport [
