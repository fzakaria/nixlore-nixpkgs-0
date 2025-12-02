From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.wagtail: 7.2 -> 7.2.1
Date: Tue, 02 Dec 2025 21:51:24 +0000
Message-ID: <467283.patch.d378278650af@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/d378278650af132591acf8d0c1c665e4fbad9550
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
