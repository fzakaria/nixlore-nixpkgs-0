From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.stackit-core: 0.4.0 -> 0.6.0
Date: Sat, 21 Nov 2026 09:32:28 +0000
Message-ID: <591220.patch.97eb88202c3d@nixpkgs.nixlore.dev>
In-Reply-To: <591220@nixpkgs.nixlore.dev>
References: <591220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591220/commits/97eb88202c3d889d47b9d694a96572fe80e47b49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/releases/tag/core/v0.6.0
---
 pkgs/development/python-modules/stackit-core/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-core/default.nix b/pkgs/development/python-modules/stackit-core/default.nix
index 3b24a33a8534..6cf2f64f8ef1 100644
--- a/pkgs/development/python-modules/stackit-core/default.nix
+++ b/pkgs/development/python-modules/stackit-core/default.nix
@@ -13,15 +13,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-core";
-  version = "0.4.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_core";
     inherit (finalAttrs) version;
-    hash = "sha256-ZwoH9kDCroAiuK5Adkkd8se29bLRL0x+EObMsH4R8iA=";
+    hash = "sha256-HtUDPx+iT8g2SCQ9ZPGis1+Y1fcTBBrIfgZcJwoMZd0=";
   };
 
+  pythonRelaxDeps = [ "urllib3" ];
+
   build-system = [ hatchling ];
 
   dependencies = [
