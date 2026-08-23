From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phonenumbers: 9.0.34 -> 9.0.37
Date: Sun, 23 Aug 2026 07:59:46 +0000
Message-ID: <555666.patch.6575e90d5df5@nixpkgs.nixlore.dev>
In-Reply-To: <555666@nixpkgs.nixlore.dev>
References: <555666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555666/commits/6575e90d5df56746efa1f8027ec0721cc45c9968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/daviddrysdale/python-phonenumbers/blob/v9.0.37/python/HISTORY.md
---
 pkgs/development/python-modules/phonenumbers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phonenumbers/default.nix b/pkgs/development/python-modules/phonenumbers/default.nix
index 906342f6e4f3..2dc35da48453 100644
--- a/pkgs/development/python-modules/phonenumbers/default.nix
+++ b/pkgs/development/python-modules/phonenumbers/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "phonenumbers";
-  version = "9.0.34";
+  version = "9.0.37";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AHUcddEWZIXKgM4C7BW2phomKOmzEzgVeTMLxwyTQHU=";
+    hash = "sha256-iSOrQTxXWyfaKBXJvvSCkBgaq1ZTmLXn4jzHrOISopM=";
   };
 
   build-system = [ setuptools ];
