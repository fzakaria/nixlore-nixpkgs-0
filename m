From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydal: 20251018.1 -> 20251115.1
Date: Sun, 16 Nov 2025 03:55:09 +0000
Message-ID: <462126.patch.ca23c5b7324e@nixpkgs.nixlore.dev>
In-Reply-To: <462126@nixpkgs.nixlore.dev>
References: <462126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462126/commits/ca23c5b7324e681763a4f8706c80454c9aa9eef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index fe850650f330..03dcfe15b050 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pydal";
-  version = "20251018.1";
+  version = "20251115.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WGMcxDY2SA9LYgqSUEf6rsBTBnXpYgqTuRGYBpA/hgk=";
+    hash = "sha256-04G7DksOLeYaNNvw6+y8lbgXVCPzqOpksV0DZy4GcIA=";
   };
 
   build-system = [ setuptools ];
