From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.es-client: 8.17.4 -> 8.18.2
Date: Mon, 11 Aug 2025 21:55:29 +0000
Message-ID: <432940.patch.a4efb2de3179@nixpkgs.nixlore.dev>
In-Reply-To: <432940@nixpkgs.nixlore.dev>
References: <432940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432940/commits/a4efb2de31790029043ee25846e30e5cd6152d49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/untergeek/es_client/releases/tag/v8.18.2
---
 pkgs/development/python-modules/es-client/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index da67670cc4ea..1f02da027f90 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   certifi,
   click,
+  cryptography,
   dotmap,
   ecs-logging,
   elastic-transport,
@@ -15,13 +16,13 @@
   pythonOlder,
   pyyaml,
   requests,
-  six,
+  tiered-debug,
   voluptuous,
 }:
 
 buildPythonPackage rec {
   pname = "es-client";
-  version = "8.17.4";
+  version = "8.18.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     owner = "untergeek";
     repo = "es_client";
     tag = "v${version}";
-    hash = "sha256-43LB0QceljuS3k+yYtJCbJsstsFr3d2h2Gnjal2HcdQ=";
+    hash = "sha256-siB17xVRS/eeKOsJcWdh4foOHXbeV8wwRclXDHodADM=";
   };
 
   pythonRelaxDeps = true;
@@ -40,12 +41,13 @@ buildPythonPackage rec {
   dependencies = [
     certifi
     click
+    cryptography
     dotmap
     ecs-logging
     elastic-transport
     elasticsearch8
     pyyaml
-    six
+    tiered-debug
     voluptuous
   ];
 
