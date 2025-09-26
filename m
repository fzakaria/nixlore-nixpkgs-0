From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.awsiotsdk: 1.24.0 -> 1.25.1
Date: Fri, 26 Sep 2025 10:20:03 +0000
Message-ID: <446302.patch.f0cbf1c39932@nixpkgs.nixlore.dev>
In-Reply-To: <446302@nixpkgs.nixlore.dev>
References: <446302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446302/commits/f0cbf1c39932ae520243be30f908e0ad12ef3556
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-iot-device-sdk-python-v2/compare/v1.24.0...v1.25.1

Changelog: https://github.com/aws/aws-iot-device-sdk-python-v2/releases/tag/v1.25.1
---
 pkgs/development/python-modules/awsiotsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
index 9d3a6408939f..8ab254c7e257 100644
--- a/pkgs/development/python-modules/awsiotsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotsdk/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "awsiotsdk";
-  version = "1.24.0";
+  version = "1.25.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "aws-iot-device-sdk-python-v2";
     tag = "v${version}";
-    hash = "sha256-bjUppd1neOEeaY+RGcyqXpjhq+plJcopxPRLUBGhks8=";
+    hash = "sha256-pF0HCUtQcDObcWVRXnG4XR/HmGcH4pR7c8oDgAtSayM=";
   };
 
   postPatch = ''
