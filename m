From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-objectstorage: 1.5.0 -> 1.6.0
Date: Sun, 18 Oct 2026 10:52:49 +0000
Message-ID: <575563.patch.8dd75a133e38@nixpkgs.nixlore.dev>
In-Reply-To: <575563@nixpkgs.nixlore.dev>
References: <575563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575563/commits/8dd75a133e38acda24668c64dbc222bdf59cf898
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/objectstorage/v1.6.0/services/objectstorage/CHANGELOG.md
---
 .../python-modules/stackit-objectstorage/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index b989e85cefee..07234b029b31 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-objectstorage";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
-    hash = "sha256-UO+2jSI0BI5XjZWQsKJlGG1dDXNsk+OUm5vQqgsH2XA=";
+    hash = "sha256-vCpHhlhF6F2JoFgLG6Nar48pKAGNes1WVPCexzv1jio=";
   };
 
   build-system = [ hatchling ];
