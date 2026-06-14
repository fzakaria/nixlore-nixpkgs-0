From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xxhash: 3.6.0 -> 3.7.0
Date: Sun, 14 Jun 2026 08:18:14 +0000
Message-ID: <531587.patch.0d0959635862@nixpkgs.nixlore.dev>
In-Reply-To: <531587@nixpkgs.nixlore.dev>
References: <531587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531587/commits/0d09596358620b6d15ba3aa35386b7a7b6f5ce42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ifduyue/python-xxhash/blob/v3.7.0/CHANGELOG.rst
---
 pkgs/development/python-modules/xxhash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xxhash/default.nix b/pkgs/development/python-modules/xxhash/default.nix
index 3bbd4f7bb2c2..8add610c7849 100644
--- a/pkgs/development/python-modules/xxhash/default.nix
+++ b/pkgs/development/python-modules/xxhash/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "xxhash";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8BYqeLE6DXYXsoRbkMdjM50fHYK7BKSwf0q1NcxeBdY=";
+    hash = "sha256-bMTu+7VCpdb/1tcOqcUClXySXoAPmYxWMOzICdZwK64=";
   };
 
   nativeBuildInputs = [ setuptools ];
