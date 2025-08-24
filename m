From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.firecrawl-py: add missing aiohttp
Date: Sun, 24 Aug 2025 08:33:27 +0000
Message-ID: <436404.patch.2d13a4916799@nixpkgs.nixlore.dev>
In-Reply-To: <436404@nixpkgs.nixlore.dev>
References: <436404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436404/commits/2d13a4916799ea28d854912203b29487c129cc58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firecrawl-py/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
index 35858d74ca5e..baf845e53b81 100644
--- a/pkgs/development/python-modules/firecrawl-py/default.nix
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   nest-asyncio,
   pydantic,
   python-dotenv,
   requests,
+  setuptools,
   websockets,
 }:
 
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     nest-asyncio
     pydantic
     python-dotenv
