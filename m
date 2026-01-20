From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.awsiotsdk: 1.27.0 -> 1.28.0
Date: Tue, 20 Jan 2026 11:02:21 +0000
Message-ID: <481919.patch.36fc5d0b6c95@nixpkgs.nixlore.dev>
In-Reply-To: <481919@nixpkgs.nixlore.dev>
References: <481919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481919/commits/36fc5d0b6c9522e7d116d8338743d6f37fd6e6cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-iot-device-sdk-python-v2/compare/v1.27.0...v1.28.0

Changelog: https://github.com/aws/aws-iot-device-sdk-python-v2/releases/tag/v1.28.0
---
 pkgs/development/python-modules/awsiotsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
index 9176ed7b2eec..a40edf846f5f 100644
--- a/pkgs/development/python-modules/awsiotsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotsdk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "awsiotsdk";
-  version = "1.27.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-iot-device-sdk-python-v2";
     tag = "v${version}";
-    hash = "sha256-CafecTMRNIKQ2FB13SLJwtYwysNMG5DYl2xfHnejApU=";
+    hash = "sha256-Cs+MbI/23bPvdZNaze7ENyEZNT/AVYsPz/dEEzaAy8c=";
   };
 
   postPatch = ''
