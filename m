From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail: 7.2 -> 7.2.1
Date: Tue, 17 Feb 2026 21:41:23 +0000
Message-ID: <491516.patch.0298a10f4103@nixpkgs.nixlore.dev>
In-Reply-To: <491516@nixpkgs.nixlore.dev>
References: <491516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491516/commits/0298a10f4103a449122ca744574dcb1db224ebea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d378278650af132591acf8d0c1c665e4fbad9550)
---
 pkgs/development/python-modules/wagtail/default.nix | 4 ++--
 pkgs/development/python-modules/wagtail/tests.nix   | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 5f569085bdc6..4c63bb18b3fc 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "wagtail";
-  version = "7.2";
+  version = "7.2.1";
   pyproject = true;
 
   # The GitHub source requires some assets to be compiled, which in turn
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   # until https://github.com/wagtail/wagtail/pull/13136 gets merged.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ijnfkIvWSrAp4IvxkfR19UzJFPhKpB6a55tBv0HVXsM=";
+    hash = "sha256-OIu0LEgYwIGk3fNub0Upv7xU7SYqkbZbDl+VFHbyz3Q=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/wagtail/tests.nix b/pkgs/development/python-modules/wagtail/tests.nix
index dc65d54a0d4f..7f44c13aed74 100644
--- a/pkgs/development/python-modules/wagtail/tests.nix
+++ b/pkgs/development/python-modules/wagtail/tests.nix
@@ -11,6 +11,7 @@
   python-dateutil,
   python,
   pytz,
+  responses,
   wagtail,
   wagtail-factories,
 }:
@@ -34,6 +35,7 @@ buildPythonPackage {
     msrest
     python-dateutil
     pytz
+    responses
     wagtail
     wagtail-factories
   ];
