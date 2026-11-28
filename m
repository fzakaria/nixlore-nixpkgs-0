From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.velbus-aio: 2026.11.3 -> 2026.11.4
Date: Sat, 28 Nov 2026 09:17:07 +0000
Message-ID: <594517.patch.1fc0dfb54964@nixpkgs.nixlore.dev>
In-Reply-To: <594517@nixpkgs.nixlore.dev>
References: <594517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594517/commits/1fc0dfb549648973b0aef415c69477b85cf84704
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.11.4
---
 pkgs/development/python-modules/velbus-aio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index ef7ec869e70f..116b10f06731 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiofile,
+  aiohttp,
   anyio,
   beautifulsoup4,
   buildPythonPackage,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "velbus-aio";
-  version = "2026.11.3";
+  version = "2026.11.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = finalAttrs.version;
-    hash = "sha256-WOqLfVH8+tRmkpdvI4NwhBSI3cCD6H4cPiqWe8Jnxuw=";
+    hash = "sha256-VHS9lBzmltx34mzj+ZFqNzh50gCqCTRBzq9nVLgkS+g=";
     fetchSubmodules = true;
   };
 
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiofile
+    aiohttp
     anyio
     beautifulsoup4
     lxml
