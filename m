From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomodernforms: 0.2.0 -> 0.3.1
Date: Sun, 13 Sep 2026 09:24:46 +0000
Message-ID: <562833.patch.14396a5bef9e@nixpkgs.nixlore.dev>
In-Reply-To: <562833@nixpkgs.nixlore.dev>
References: <562833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562833/commits/14396a5bef9e2a71896e88eedb1a45de5f67cd04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomodernforms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 38d01cb8d4d8..d9d016c8cbed 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomodernforms";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wonderslug";
     repo = "aiomodernforms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KSCADrZJgoXTo6+k3fVd0eQzattKmmT8HYyEAogrGDU=";
+    hash = "sha256-kLebIcnNOj9XrP7yc5eH7vMd61s5S/JhgPmB60xoRpU=";
   };
 
   build-system = [ setuptools ];
