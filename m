From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioftp: 0.28.0 -> 0.28.3
Date: Fri, 30 Oct 2026 11:13:37 +0000
Message-ID: <580929.patch.0ede0ccd5b5c@nixpkgs.nixlore.dev>
In-Reply-To: <580929@nixpkgs.nixlore.dev>
References: <580929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580929/commits/0ede0ccd5b5cae60cd1d628ac62dc575ed7d92ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aio-libs/aioftp/blob/0.28.3/history.rst
---
 pkgs/development/python-modules/aioftp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
index a5485971095d..ee4c326d4214 100644
--- a/pkgs/development/python-modules/aioftp/default.nix
+++ b/pkgs/development/python-modules/aioftp/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioftp";
-  version = "0.28.0";
+  version = "0.28.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MR9m6f9yYFX3PnR2T7YuCXq4Btoxd8E/E1bI5+r5pl0=";
+    hash = "sha256-8FTzryhbSVhiEiDwTOdV5YkHFAGB6V76hZNpCRyS0EA=";
   };
 
   build-system = [ setuptools ];
