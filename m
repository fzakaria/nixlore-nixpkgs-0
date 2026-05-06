From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/73] python3Packages.universal-silabs-flasher: 1.0.3 -> 1.1.0
Date: Wed, 06 May 2026 16:41:58 +0000
Message-ID: <517365.patch.79c49ed8ef7d@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/79c49ed8ef7d2960aedd4cf6b0415922f0770572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NabuCasa/universal-silabs-flasher/compare/v1.0.3...v1.1.0

Changelog: https://github.com/NabuCasa/universal-silabs-flasher/releases/tag/v1.1.0
---
 .../universal-silabs-flasher/default.nix               | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 6b8275cec207..3dfe5d65a46a 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -8,12 +8,11 @@
   setuptools,
 
   # dependencies
+  aiohttp,
   bellows,
-  click,
   coloredlogs,
   crc,
   gpiod,
-  pyserial-asyncio-fast,
   tqdm,
   typing-extensions,
   zigpy,
@@ -26,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "universal-silabs-flasher";
-  version = "1.0.3";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "universal-silabs-flasher";
     tag = "v${version}";
-    hash = "sha256-6rdWi+un85YWSann2zHFFnWvAZF6V8wXBP1VunaiZMo=";
+    hash = "sha256-niNjHhOwy+5mgs4UY9bIBykmZ+7TifbYnMuG1LAV7PA=";
   };
 
   postPatch = ''
@@ -45,11 +44,10 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     bellows
-    click
     coloredlogs
     crc
-    pyserial-asyncio-fast
     tqdm
     typing-extensions
     zigpy
