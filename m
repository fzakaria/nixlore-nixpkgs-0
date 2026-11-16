From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-generator: 2.1.8 -> 2.1.9
Date: Mon, 16 Nov 2026 09:47:39 +0000
Message-ID: <588943.patch.91787c4896be@nixpkgs.nixlore.dev>
In-Reply-To: <588943@nixpkgs.nixlore.dev>
References: <588943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588943/commits/91787c4896be31f111c697669b5b0ee4b78318b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamdual/ua-generator/compare/2.1.8...2.1.9

Changelog: https://github.com/iamdual/ua-generator/releases/tag/2.1.9
---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index 5e1789267933..62564f3736f8 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.8";
+  version = "2.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-dFhaQboiJmri3B5cIuX0fxIiFR1MtoOIeACLlazILWc=";
+    hash = "sha256-bqiln1ikupG3aacxEz+0OAczYl6Au378IJx7iuisLUo=";
   };
 
   build-system = [ setuptools ];
