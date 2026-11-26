From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-toolbox: 4.3.1 -> 4.4.0
Date: Thu, 26 Nov 2026 11:19:21 +0000
Message-ID: <593576.patch.d4d764f5adc8@nixpkgs.nixlore.dev>
In-Reply-To: <593576@nixpkgs.nixlore.dev>
References: <593576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593576/commits/d4d764f5adc8ecec7bac9f26d1a736b63e465a39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-toolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
index 04f3ec9b2ca7..6c3f8c32e8c4 100644
--- a/pkgs/development/python-modules/sphinx-toolbox/default.nix
+++ b/pkgs/development/python-modules/sphinx-toolbox/default.nix
@@ -23,13 +23,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-toolbox";
-  version = "4.3.1";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "sphinx_toolbox";
-    hash = "sha256-BcX9Ot1+YO8GJuUq1XQ51pW96JUYqFy1qIvY+scb4os=";
+    hash = "sha256-7J2A3EtnDr7Uk5TMDgUbNnZ3IjRDdVSzw26yrtreyss=";
   };
 
   pythonRelaxDeps = [
