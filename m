From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.volvocarsapi: 0.4.1 -> 0.4.2
Date: Tue, 02 Sep 2025 16:40:12 +0000
Message-ID: <439624.patch.a570dc701636@nixpkgs.nixlore.dev>
In-Reply-To: <439624@nixpkgs.nixlore.dev>
References: <439624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439624/commits/a570dc7016363b34f9eced9aac36e00dba8e4eb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thomasddn/volvo-cars-api/compare/v0.4.1...v0.4.2

Changelog: https://github.com/thomasddn/volvo-cars-api/releases/tag/v0.4.2
---
 pkgs/development/python-modules/volvocarsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index 7d0dfc1fbb37..f63f3a7fcd79 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "volvocarsapi";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "thomasddn";
     repo = "volvo-cars-api";
     tag = "v${version}";
-    hash = "sha256-YMrhVxDm8Cp8vbMVtdq6yoaAu8nUB7L2YG+LSkvMdZs=";
+    hash = "sha256-mVr9bhWK4VWFnR6yfNVFYGMKRSv4XrYP2Wb3nlnDZ+E=";
   };
 
   build-system = [
