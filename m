From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.std-uritemplate: 2.0.8 -> 2.0.10
Date: Sun, 24 May 2026 09:08:27 +0000
Message-ID: <523575.patch.c7db1ec6547c@nixpkgs.nixlore.dev>
In-Reply-To: <523575@nixpkgs.nixlore.dev>
References: <523575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523575/commits/c7db1ec6547cde507207d96f6b94e16f8661b13a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/std-uritemplate/std-uritemplate/releases/tag/2.0.10
---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index d6d2a4a1174e..6d537bbb6171 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "std-uritemplate";
-  version = "2.0.8";
+  version = "2.0.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit version;
-    hash = "sha256-E4zv8sW/7ximUDcqXoyC/n94DIcjVRPebDQvtffhg0c=";
+    hash = "sha256-NQSKMiIXrtl2b9/+WmnwYy9zGVd6SiZSaHYc1P+jIF4=";
   };
 
   build-system = [ poetry-core ];
