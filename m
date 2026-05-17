From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.mypy: 1.20.1 -> 2.1.0
Date: Sun, 17 May 2026 21:10:48 +0000
Message-ID: <521373.patch.c5d5b72238ae@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/c5d5b72238ae3cb8764a30d85691139a8d61e49a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index add7605c4a9b..b758998c6dbc 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -12,6 +12,7 @@
   setuptools,
   types-psutil,
   types-setuptools,
+  ast-serialize,
 
   # propagates
   librt,
@@ -33,7 +34,7 @@
 
 buildPythonPackage rec {
   pname = "mypy";
-  version = "1.20.1";
+  version = "2.1.0";
   pyproject = true;
 
   # relies on several CPython internals
@@ -43,7 +44,7 @@ buildPythonPackage rec {
     owner = "python";
     repo = "mypy";
     tag = "v${version}";
-    hash = "sha256-MQZZyGu6xFh3wO+0lWED+mingjK92v/onljtp9gylmM=";
+    hash = "sha256-sm/pxQGxH5XuPH7B8i3fpp30KaFU9aSp6BT67UcDPvU=";
   };
 
   passthru.updateScript = gitUpdater {
@@ -57,6 +58,7 @@ buildPythonPackage rec {
     types-psutil
     types-setuptools
     typing-extensions
+    ast-serialize
   ];
 
   dependencies = [
