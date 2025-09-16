From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioridwell: 2024.01.0 -> 2025.09.0
Date: Tue, 16 Sep 2025 18:22:43 +0000
Message-ID: <443537.patch.b72bc569d53e@nixpkgs.nixlore.dev>
In-Reply-To: <443537@nixpkgs.nixlore.dev>
References: <443537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443537/commits/b72bc569d53e0b3e9d948f600190f4c1dc0148e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bachya/aioridwell/compare/2024.01.0...2025.09.0

Changelog: https://github.com/bachya/aioridwell/releases/tag/2025.09.0
---
 pkgs/development/python-modules/aioridwell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioridwell/default.nix b/pkgs/development/python-modules/aioridwell/default.nix
index 0e9cbce40b04..c8838c22e11c 100644
--- a/pkgs/development/python-modules/aioridwell/default.nix
+++ b/pkgs/development/python-modules/aioridwell/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aioridwell";
-  version = "2024.01.0";
+  version = "2025.09.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "bachya";
     repo = "aioridwell";
     tag = version;
-    hash = "sha256-B5k8uXDHq0U6fJVW8oy2sWUj5OIVGUfe9EtCjnIr3OE=";
+    hash = "sha256-lZ4Hmf1OruKTUMkpPYhqkqj+j+yeckXynjxa1oOtXzc=";
   };
 
   nativeBuildInputs = [ poetry-core ];
