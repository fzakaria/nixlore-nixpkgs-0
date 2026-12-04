From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-objectstorage: 1.8.0 -> 1.9.0
Date: Fri, 04 Dec 2026 16:26:16 +0000
Message-ID: <597555.patch.01ccb93c6114@nixpkgs.nixlore.dev>
In-Reply-To: <597555@nixpkgs.nixlore.dev>
References: <597555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597555/commits/01ccb93c61149c580bd43a98754b319c9d391e02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/objectstorage/v1.9.0/services/objectstorage/CHANGELOG.md
---
 .../python-modules/stackit-objectstorage/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index 5fae9fc5d1be..e4e9b9e74f88 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-objectstorage";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
-    hash = "sha256-ihpbUEYsDmGAviNQZOGC8Zr4wHr8VH8i9pX05h+Tcgk=";
+    hash = "sha256-4nKH1s6GmO1GD1d5M2jUG5tBhrZW6Bjr++L5Sr2y6O8=";
   };
 
   build-system = [ hatchling ];
