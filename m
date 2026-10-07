From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.midea-local: 11.0.1 -> 12.2.0
Date: Wed, 07 Oct 2026 16:29:35 +0000
Message-ID: <571402.patch.f7d5e22dca62@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f7d5e22dca6287c355e1365595139e110de3c4ea
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/midea-lan/midea-local/releases/tag/v12.2.0
---
 pkgs/development/python-modules/midea-local/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index ecf4aa2adbce..c9e2850d33d5 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   aiofiles,
   aiohttp,
+  anyio,
   colorlog,
   defusedxml,
   ifaddr,
@@ -17,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "11.0.1";
+  version = "12.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Yx3i/zZvVqZrlsbLxkWWFAITFnwOAaaiBoFfjaYbKw=";
+    hash = "sha256-zaEVje2/whWj8PtKNO1WnpKkTdfwG+wor2raNrlAc4w=";
   };
 
   build-system = [ setuptools ];
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiofiles
     aiohttp
+    anyio
     colorlog
     defusedxml
     ifaddr
