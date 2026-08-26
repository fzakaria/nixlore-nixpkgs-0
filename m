From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.boto3-stubs: 1.43.80 -> 1.43.81
Date: Wed, 26 Aug 2026 07:02:05 +0000
Message-ID: <556655.patch.b0b3853b8455@nixpkgs.nixlore.dev>
In-Reply-To: <556655@nixpkgs.nixlore.dev>
References: <556655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556655/commits/b0b3853b8455324d7bd8a545da42652257f1c8d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index bde14c663c31..51fb00adb132 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.80";
+  version = "1.43.81";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-4TRCuqqmiuH47E7NGcIy6dPgtZkWQPG8tsesLDhaO3s=";
+    hash = "sha256-E8luKw5f4LeW/BRhWknhxXQz2zlE8wxILbGbAUhzZfs=";
   };
 
   build-system = [ setuptools ];
