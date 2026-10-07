From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.aiomodernforms: 0.2.0 -> 0.3.1
Date: Wed, 07 Oct 2026 16:29:14 +0000
Message-ID: <571402.patch.6653e1586a76@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/6653e1586a7638e9f60eda3e86a2461cd12e3780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wonderslug/aiomodernforms/releases/tag/v0.3.1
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
