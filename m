From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.sqlobject: 3.13.0 -> 3.13.1
Date: Wed, 21 Jan 2026 17:41:55 +0000
Message-ID: <482364.patch.859cb77fd23e@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/859cb77fd23e7328ebbb3f2c29cf0dca31a4429f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sqlobject/sqlobject/blob/3.13.1/docs/News.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/sqlobject/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sqlobject/default.nix b/pkgs/development/python-modules/sqlobject/default.nix
index 542f40647f0d..f789b97a0eb2 100644
--- a/pkgs/development/python-modules/sqlobject/default.nix
+++ b/pkgs/development/python-modules/sqlobject/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "sqlobject";
-  version = "3.13.0";
+  version = "3.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlobject";
     repo = "sqlobject";
     tag = version;
-    hash = "sha256-KcpbGqNsR77kwbTLKwvwWpyLvF1UowIsKM7Kirs7Zw4=";
+    hash = "sha256-Qbb48z4DrD/M8e26+5NjPcA0b3gxHeAxj1X/jSrTwx0=";
   };
 
   build-system = [ setuptools ];
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = {
     description = "Object Relational Manager for providing an object interface to your database";
     homepage = "https://www.sqlobject.org/";
-    changelog = "https://github.com/sqlobject/sqlobject/blob/${version}/docs/News.rst";
+    changelog = "https://github.com/sqlobject/sqlobject/blob/${src.tag}/docs/News.rst";
     license = lib.licenses.lgpl21Only;
     maintainers = [ ];
   };
