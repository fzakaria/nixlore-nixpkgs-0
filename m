From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python313Packages.pycomm3: 1.2.14 -> 1.2.16
Date: Tue, 30 Dec 2025 00:33:04 +0000
Message-ID: <475186.patch.f3dbb4da2648@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/f3dbb4da2648a58a20497e324d1cc3ba3cd74eaa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ottowayi/pycomm3/compare/v1.2.14...v1.2.16

Changelog: https://github.com/ottowayi/pycomm3/releases/tag/v1.2.16
---
 pkgs/development/python-modules/pycomm3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycomm3/default.nix b/pkgs/development/python-modules/pycomm3/default.nix
index 3b14843b68f3..23f6508e13e9 100644
--- a/pkgs/development/python-modules/pycomm3/default.nix
+++ b/pkgs/development/python-modules/pycomm3/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pycomm3";
-  version = "1.2.14";
+  version = "1.2.16";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "ottowayi";
     repo = "pycomm3";
     tag = "v${version}";
-    hash = "sha256-KdvmISMH2HHU8N665QevVw7q9Qs5CwjXxcWpLoziY/Y=";
+    hash = "sha256-xcN0TKwWg23CDBmwMRZlPFuKYpeLg7KSXzhRtNuP6Ls=";
   };
 
   build-system = [ setuptools ];
