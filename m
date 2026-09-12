From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-resourcemanager: 0.10.0 -> 0.11.0
Date: Sat, 12 Sep 2026 07:50:02 +0000
Message-ID: <562512.patch.f1037a773576@nixpkgs.nixlore.dev>
In-Reply-To: <562512@nixpkgs.nixlore.dev>
References: <562512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562512/commits/f1037a773576e6946af29fd11496dde85a2d30cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/blob/services/resourcemanager/v0.11.0/services/resourcemanager/CHANGELOG.md
---
 .../python-modules/stackit-resourcemanager/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-resourcemanager/default.nix b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
index 6376eb2aadbe..31b1dbbb6ecd 100644
--- a/pkgs/development/python-modules/stackit-resourcemanager/default.nix
+++ b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-resourcemanager";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_resourcemanager";
     inherit (finalAttrs) version;
-    hash = "sha256-6uE/SRpU3eToPJIKgoTN7ksLjo4n0lQ1KrHZKY4M3nQ=";
+    hash = "sha256-BGAL2riV24uUzBfjIxuWHWkdADwRHZi8eb0YjdSE2NQ=";
   };
 
   build-system = [ hatchling ];
