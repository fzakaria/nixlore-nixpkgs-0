From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.getjump: 2.10.2 -> 3.0.2
Date: Wed, 21 Oct 2026 11:44:38 +0000
Message-ID: <576799.patch.dc2fba14eb35@nixpkgs.nixlore.dev>
In-Reply-To: <576799@nixpkgs.nixlore.dev>
References: <576799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576799/commits/dc2fba14eb356cfcf5782391f121cf41d8f71c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/getjump/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/getjump/default.nix b/pkgs/development/python-modules/getjump/default.nix
index 43f8f8ceb540..5dcc04abb661 100644
--- a/pkgs/development/python-modules/getjump/default.nix
+++ b/pkgs/development/python-modules/getjump/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "getjump";
-  version = "2.10.2";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ui9H4gVpo90UQ/sm2h58um0ZFcXrDPe6kaw4S91rAhw=";
+    hash = "sha256-lQQKsTGrrIP1DpswMPXFew1mNV0AXt5pkDnOeVLuafU=";
   };
 
   pythonRelaxDeps = [
