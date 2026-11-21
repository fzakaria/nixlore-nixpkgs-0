From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.stackit-objectstorage: 1.6.0 -> 1.8.0
Date: Sat, 21 Nov 2026 09:32:29 +0000
Message-ID: <591220.patch.b89c424d2293@nixpkgs.nixlore.dev>
In-Reply-To: <591220@nixpkgs.nixlore.dev>
References: <591220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591220/commits/b89c424d2293fb10b003b50629d9c75d1c8a2b39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/objectstorage/v1.8.0/services/objectstorage/CHANGELOG.md
---
 .../python-modules/stackit-objectstorage/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index 7a4eb380df6b..5fae9fc5d1be 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-objectstorage";
-  version = "1.6.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
-    hash = "sha256-vCpHhlhF6F2JoFgLG6Nar48pKAGNes1WVPCexzv1jio=";
+    hash = "sha256-ihpbUEYsDmGAviNQZOGC8Zr4wHr8VH8i9pX05h+Tcgk=";
   };
 
   build-system = [ hatchling ];
