From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-generator: 2.1.9 -> 2.1.10
Date: Wed, 02 Dec 2026 10:24:55 +0000
Message-ID: <596544.patch.ffa22b365783@nixpkgs.nixlore.dev>
In-Reply-To: <596544@nixpkgs.nixlore.dev>
References: <596544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596544/commits/ffa22b365783949111ab15c65693601354a27b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index 62564f3736f8..963973a63415 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.9";
+  version = "2.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-bqiln1ikupG3aacxEz+0OAczYl6Au378IJx7iuisLUo=";
+    hash = "sha256-ocUxujPvzZNJlG2voNThYYF1sPqhoBl+QxB+1FYskXk=";
   };
 
   build-system = [ setuptools ];
