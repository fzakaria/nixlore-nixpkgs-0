From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python313Packages.pyexploitdb: remove disabled
Date: Wed, 08 Oct 2025 16:21:00 +0000
Message-ID: <449983.patch.cda297b06ead@nixpkgs.nixlore.dev>
In-Reply-To: <449983@nixpkgs.nixlore.dev>
References: <449983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449983/commits/cda297b06ead5a1930ced0c987cbdc8fca266d2f
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction for Python versions older than 3.7.
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index b5923f2c8d72..a6c09d40b976 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   gitpython,
-  pythonOlder,
   requests,
   setuptools,
 }:
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.2.101";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "pyExploitDb";
     inherit version;
