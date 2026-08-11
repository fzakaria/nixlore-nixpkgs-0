From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bittensor-core: 0.1.1 -> 0.1.2
Date: Tue, 11 Aug 2026 10:35:04 +0000
Message-ID: <551434.patch.da956994fbb2@nixpkgs.nixlore.dev>
In-Reply-To: <551434@nixpkgs.nixlore.dev>
References: <551434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551434/commits/da956994fbb2b646b546e719fea4b56484b6197c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bittensor-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bittensor-core/default.nix b/pkgs/development/python-modules/bittensor-core/default.nix
index 524fa9e0c788..2c2eb82ea129 100644
--- a/pkgs/development/python-modules/bittensor-core/default.nix
+++ b/pkgs/development/python-modules/bittensor-core/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bittensor-core";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "bittensor_core";
     inherit (finalAttrs) version;
-    hash = "sha256-xAw0uZhjc0uoh/6bzFFp4IvqyV7vc6cPnrjkMLIvjLU=";
+    hash = "sha256-PsnNAB69iou4LgmPtsLwdrCI0mjygc4GH8qysm1I7DQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
