From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.find-libpython: 0.4.0 -> 0.4.1
Date: Sun, 03 Aug 2025 20:47:45 +0000
Message-ID: <430748.patch.1b545120cfe4@nixpkgs.nixlore.dev>
In-Reply-To: <430748@nixpkgs.nixlore.dev>
References: <430748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430748/commits/1b545120cfe48a0dd1e59a0a790ae5745f151887
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ktbarrett/find_libpython/compare/refs/tags/v0.4.0...refs/tags/v0.4.1

Changelog: https://github.com/ktbarrett/find_libpython/releases/tag/v0.4.1
---
 pkgs/development/python-modules/find-libpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/find-libpython/default.nix b/pkgs/development/python-modules/find-libpython/default.nix
index 6a8ea5cd85a1..645029023d1f 100644
--- a/pkgs/development/python-modules/find-libpython/default.nix
+++ b/pkgs/development/python-modules/find-libpython/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "find-libpython";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "ktbarrett";
     repo = "find_libpython";
     tag = "v${version}";
-    hash = "sha256-rYVGE9P5Xtm32kMoiqaZVMgnDbX3JBnI1uV80aNNOfw=";
+    hash = "sha256-6VRUkRACtZt8n2VT5MwxZ51/ep+Lt/jmEGyfI1zseJw=";
   };
 
   nativeBuildInputs = [
