From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.xkcdpass: 1.20.0 -> 1.30.0
Date: Mon, 15 Sep 2025 03:52:09 +0000
Message-ID: <443053.patch.b285034a8870@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/b285034a88707bd3e84907c62f9b3841526c074f
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/xkcdpass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
index 95b2442a3f3c..504ba352f614 100644
--- a/pkgs/development/python-modules/xkcdpass/default.nix
+++ b/pkgs/development/python-modules/xkcdpass/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "xkcdpass";
-  version = "1.20.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tav9fStZzdpZ+Tf7IiEKxGSa0NLgnh+Hv+dKVOI60Yo=";
+    hash = "sha256-ijprYCVdpA0OXIEkWCgCeMgtLBy5DkivvWd327+HlcM=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
