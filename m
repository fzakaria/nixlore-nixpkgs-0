From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.sphinxcontrib-apidoc: 0.5.0 -> 0.6.0
Date: Wed, 23 Jul 2025 20:31:10 +0000
Message-ID: <427857.patch.d405385b230a@nixpkgs.nixlore.dev>
In-Reply-To: <427857@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857/commits/d405385b230ae44cf6390f08edd9a1084d6faa7b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sphinx-contrib/apidoc/compare/0.5.0...0.6.0
---
 .../python-modules/sphinxcontrib-apidoc/default.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
index c082247fbaf9..71878c9b3418 100644
--- a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
@@ -8,12 +8,13 @@
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-apidoc";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Ze/NkiEqX4I3FfuV7gmLRYprsJpe5hfZ7T3q2XF3zVU=";
+    pname = "sphinxcontrib_apidoc";
+    inherit version;
+    hash = "sha256-MpuYENZpiPSOEnpr0YzI77vRzSC43rRpGjVzivSa2I0=";
   };
 
   postPatch = ''
