From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.islpy: 2026.1 -> 2026.2.2
Date: Sun, 20 Sep 2026 16:07:10 +0000
Message-ID: <565275.patch.68161dd4ed36@nixpkgs.nixlore.dev>
In-Reply-To: <565275@nixpkgs.nixlore.dev>
References: <565275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565275/commits/68161dd4ed362da3e9885ae6c3bf163e0e015292
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/islpy/compare/v2026.1...v2026.2.2

Changelog: https://github.com/inducer/islpy/releases/tag/v2026.2.2
---
 pkgs/development/python-modules/islpy/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 7f53c3e36a00..23fb30ef3781 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -5,7 +5,7 @@
 
   # build-system
   cmake,
-  nanobind,
+  nanobind_3,
   ninja,
   pcpp,
   scikit-build-core,
@@ -20,19 +20,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "islpy";
-  version = "2026.1";
+  version = "2026.2.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "islpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WZl9ix9ZwJsoUCJ23bYcuYGiJzcOMh7I38PHVxWrPBo=";
+    hash = "sha256-rsmEMZty80qG1RXf2V5MXwchv0sQZ3jV9Go7FXzKzNY=";
   };
 
   build-system = [
     cmake
-    nanobind
+    nanobind_3
     ninja
     pcpp
     scikit-build-core
