From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsel: 1.11.0 -> 1.12.1
Date: Sun, 27 Sep 2026 23:16:08 +0000
Message-ID: <567692.patch.9f44e1cd2d54@nixpkgs.nixlore.dev>
In-Reply-To: <567692@nixpkgs.nixlore.dev>
References: <567692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567692/commits/9f44e1cd2d54b11afca76062fcaa417560fd2e32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsel/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/parsel/default.nix b/pkgs/development/python-modules/parsel/default.nix
index 4def7d66d7f2..3a0a8de30842 100644
--- a/pkgs/development/python-modules/parsel/default.nix
+++ b/pkgs/development/python-modules/parsel/default.nix
@@ -6,7 +6,6 @@
   hatchling,
   jmespath,
   lxml,
-  packaging,
   psutil,
   pytestCheckHook,
   sybil,
@@ -15,12 +14,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsel";
-  version = "1.11.0";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WSX+CH6xb8QEp+2R4x4sHiqbIw2ktk802BNYwNDifog=";
+    hash = "sha256-9SbfhG86keE/VJkVbqPnVRFINM0Sa2LNHXhO9VjzpxM=";
   };
 
   build-system = [ hatchling ];
@@ -29,7 +28,6 @@ buildPythonPackage (finalAttrs: {
     cssselect
     jmespath
     lxml
-    packaging
     w3lib
   ];
 
