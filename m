From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appnope: 0.1.4 -> 1.0.0
Date: Sun, 30 Aug 2026 02:18:53 +0000
Message-ID: <557883.patch.7adb46d17376@nixpkgs.nixlore.dev>
In-Reply-To: <557883@nixpkgs.nixlore.dev>
References: <557883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557883/commits/7adb46d173764051df2a9bbf6cfc1f3e7aedd45b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/appnope/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/appnope/default.nix b/pkgs/development/python-modules/appnope/default.nix
index 12e720eb3618..f647b3834520 100644
--- a/pkgs/development/python-modules/appnope/default.nix
+++ b/pkgs/development/python-modules/appnope/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "appnope";
-  version = "0.1.4";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "minrk";
     repo = "appnope";
     tag = finalAttrs.version;
-    hash = "sha256-We7sZKVbQFIMdZpS+VMdi0RH1O/qtFNrfJNg/98tO5A=";
+    hash = "sha256-saJ68R4zdquTWWT/QuWZk6oQhcx3R+AmVBYt/NmFtyM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   checkInputs = [ pytestCheckHook ];
 
