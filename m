From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vtherm-api: 0.3.0 -> 0.5.0
Date: Tue, 22 Sep 2026 23:39:13 +0000
Message-ID: <566038.patch.50c2c0a9c6d1@nixpkgs.nixlore.dev>
In-Reply-To: <566038@nixpkgs.nixlore.dev>
References: <566038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566038/commits/50c2c0a9c6d1de11c1ddca6cd523165f61ce71c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vtherm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
index bc8f9d5dbe6a..e06be649cc40 100644
--- a/pkgs/development/python-modules/vtherm-api/default.nix
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vtherm-api";
-  version = "0.3.0";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jmcollin78";
     repo = "vtherm_api";
     tag = finalAttrs.version;
-    hash = "sha256-8YE9+Y+R6TvBKssRPvDLSdVzonDawWgg01Ngk94eMzM=";
+    hash = "sha256-lhESu3rAvlbTYV2O3d3oTZiiwbzXzumqUvNNptpgsT8=";
   };
 
   build-system = [ setuptools ];
