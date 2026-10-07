From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.whirlpool-sixth-sense: 1.4.0 -> 2.1.0
Date: Wed, 07 Oct 2026 16:30:12 +0000
Message-ID: <571402.patch.2eeff16a30a7@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/2eeff16a30a76b35acbe69688561e4ea2f64e6e3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/abmantis/whirlpool-sixth-sense/releases/tag/2.1.0
---
 .../python-modules/whirlpool-sixth-sense/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
index d4d8b5c96b45..c49be95fee19 100644
--- a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
+++ b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
@@ -7,6 +7,7 @@
   async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
+  paho-mqtt,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-mock,
@@ -17,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whirlpool-sixth-sense";
-  version = "1.4.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abmantis";
     repo = "whirlpool-sixth-sense";
     tag = finalAttrs.version;
-    hash = "sha256-2AF48T/yl5jKlvb8sSwiiAEDi2WSrDHB7bs+AbNt6A8=";
+    hash = "sha256-D7rI4FEBXhx4czY/JTgjga1lW1WLSCV9d+5N2js2t3E=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
     aioconsole
     aiohttp
     async-timeout
+    paho-mqtt
     websockets
   ];
 
