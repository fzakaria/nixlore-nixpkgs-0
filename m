From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.checkdmarc: 5.10.5 -> 5.10.8
Date: Tue, 16 Sep 2025 16:09:33 +0000
Message-ID: <443487.patch.701010b622d0@nixpkgs.nixlore.dev>
In-Reply-To: <443487@nixpkgs.nixlore.dev>
References: <443487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443487/commits/701010b622d05882d359655695801800a66c664f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/domainaware/checkdmarc/compare/5.10.5...5.10.8

Changelog: https://github.com/domainaware/checkdmarc/blob/5.10.8/CHANGELOG.md
---
 pkgs/development/python-modules/checkdmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index 2079c9bfcfbc..900d86663357 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "checkdmarc";
-  version = "5.10.5";
+  version = "5.10.8";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "domainaware";
     repo = "checkdmarc";
     tag = version;
-    hash = "sha256-wXHfeWQ8ClTTWJQ4b9SGn8is5e103lgIyRvC+ACTmcE=";
+    hash = "sha256-+vRHuTUKO0O/B6d9+p79wSkwAngG+h7p4P7DAR+bCKA=";
   };
 
   pythonRelaxDeps = [ "xmltodict" ];
