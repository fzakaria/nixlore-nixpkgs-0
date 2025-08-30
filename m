From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qt-material: 2.14 -> 2.17
Date: Sat, 30 Aug 2025 23:14:48 +0000
Message-ID: <438750.patch.aaa14e7725c8@nixpkgs.nixlore.dev>
In-Reply-To: <438750@nixpkgs.nixlore.dev>
References: <438750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438750/commits/aaa14e7725c8f938060c18dcc9033973d1ce71e3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.

(cherry picked from commit 7b21af5aba61994e437adf3470e2579654d3f91b)
---
 pkgs/development/python-modules/qt-material/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qt-material/default.nix b/pkgs/development/python-modules/qt-material/default.nix
index 2a6d64c55e22..24c279dc3e89 100644
--- a/pkgs/development/python-modules/qt-material/default.nix
+++ b/pkgs/development/python-modules/qt-material/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "qt-material";
-  version = "2.14";
+  version = "2.17";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tdu1relyF8964za7fAR8kL6zncfyBIpJjJFq1fL3riM=";
+    hash = "sha256-tQCgwfXvj0aozwN9GqW9+epOthgYC2MyU5373QZHrQ0=";
   };
 
   propagatedBuildInputs = [ jinja2 ];
