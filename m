From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awsiotsdk: 1.31.1 -> 1.31.2
Date: Thu, 10 Dec 2026 08:00:54 +0000
Message-ID: <600219.patch.3edd05b1ee22@nixpkgs.nixlore.dev>
In-Reply-To: <600219@nixpkgs.nixlore.dev>
References: <600219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600219/commits/3edd05b1ee22c7a7b3d18a53df81b5bca05c8631
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-iot-device-sdk-python-v2/compare/v1.31.1...v1.31.2

Changelog: https://github.com/aws/aws-iot-device-sdk-python-v2/releases/tag/v1.31.2
---
 pkgs/development/python-modules/awsiotsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
index 566998d06d79..ebff8ba1f5d5 100644
--- a/pkgs/development/python-modules/awsiotsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotsdk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awsiotsdk";
-  version = "1.31.1";
+  version = "1.31.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-iot-device-sdk-python-v2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WqNqCpZQMyQoFPPojUAL0Vt5Miij06RmJhsi1Jq37xQ=";
+    hash = "sha256-wIinETvvb04Aq0CEeXwCCtAoClEGhmdbp/ppaPlX6EQ=";
   };
 
   postPatch = ''
