From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vit: 2.3.4 -> 2.3.5
Date: Thu, 05 Nov 2026 08:51:20 +0000
Message-ID: <583521.patch.2b2d9083b494@nixpkgs.nixlore.dev>
In-Reply-To: <583521@nixpkgs.nixlore.dev>
References: <583521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583521/commits/2b2d9083b49472e491a0163cb7544d0ec1562ace
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vit/package.nix b/pkgs/by-name/vi/vit/package.nix
index ab99ca305fd3..a7492dafb44d 100644
--- a/pkgs/by-name/vi/vit/package.nix
+++ b/pkgs/by-name/vi/vit/package.nix
@@ -10,13 +10,13 @@ with python3Packages;
 
 buildPythonApplication (finalAttrs: {
   pname = "vit";
-  version = "2.3.4";
+  version = "2.3.5";
   pyproject = true;
   disabled = lib.versionOlder python.version "3.7";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-NGohCqDedUz3ra9zcjv30syO51Tut4XrGDcNM/dOXOI=";
+    hash = "sha256-8JlNMJevKQR4sIq7EebebvhGHV/DF72V/Upymp3VfR4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
