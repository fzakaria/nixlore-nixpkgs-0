From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.app-model: 0.4.0 -> 0.5.0
Date: Fri, 12 Sep 2025 18:10:13 +0000
Message-ID: <442433.patch.a4073beca306@nixpkgs.nixlore.dev>
In-Reply-To: <442433@nixpkgs.nixlore.dev>
References: <442433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442433/commits/a4073beca306c9d165a8db2bdfb8fd124dc5e7d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyapp-kit/app-model/compare/v0.4.0...v0.5.0

Changelog: https://github.com/pyapp-kit/app-model/blob/v0.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/app-model/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/app-model/default.nix b/pkgs/development/python-modules/app-model/default.nix
index 3dc700a076b9..48acc0b9df0b 100644
--- a/pkgs/development/python-modules/app-model/default.nix
+++ b/pkgs/development/python-modules/app-model/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "app-model";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "pyapp-kit";
     repo = "app-model";
     tag = "v${version}";
-    hash = "sha256-T7aUwdne1rUzhVRotlxDvEBm3mi/frUQziZdLo53Lsg=";
+    hash = "sha256-e/CAeeMaMy8uDgI5NuUokWJNUl/H89am2jYJ2AqPiz4=";
   };
 
   build-system = [
