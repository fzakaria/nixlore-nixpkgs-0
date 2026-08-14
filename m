From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioswitcher: 6.1.3 -> 6.2.0
Date: Fri, 14 Aug 2026 06:56:10 +0000
Message-ID: <552553.patch.ae75f1e9c14b@nixpkgs.nixlore.dev>
In-Reply-To: <552553@nixpkgs.nixlore.dev>
References: <552553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552553/commits/ae75f1e9c14b0f8e7266a43438b5f30ac0f63f46
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/6.2.0
---
 pkgs/development/python-modules/aioswitcher/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 68c57cc2a9a2..54bd51a4e796 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
-  poetry-core,
+  hatchling,
   pycryptodome,
   pytest-asyncio,
   pytest-mockservers,
@@ -18,19 +18,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.1.3";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-keYdXySanOtJ0F/aT7KGvSB5GYFCDhwxXqUAMSXwYpA=";
+    hash = "sha256-1/XCtqz0Ubh3iPQRj5WCsFLe2doULFmGvOiGOoEw88g=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [ "aiohttp" ];
 
