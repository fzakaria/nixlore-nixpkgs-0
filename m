From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-objectstorage: 1.6.0 -> 1.8.0
Date: Mon, 28 Sep 2026 21:53:43 +0000
Message-ID: <568035.patch.031c2a8ba219@nixpkgs.nixlore.dev>
In-Reply-To: <568035@nixpkgs.nixlore.dev>
References: <568035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568035/commits/031c2a8ba219e32dabfd60f861818dbc2cfa866f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
