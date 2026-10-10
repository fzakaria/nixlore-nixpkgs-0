From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] python3Packages.boto3-stubs: 1.43.109 -> 1.43.110
Date: Sat, 10 Oct 2026 07:44:56 +0000
Message-ID: <572376.patch.ec65361897dd@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/ec65361897ddefbd466198cff50795a6ba940837
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 8f427177d971..c350f23a5d40 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.109";
+  version = "1.43.110";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-7hkBvSmMWYAMgW9nQRCB37Dl2KVRDYXSK9FIEYD0m6I=";
+    hash = "sha256-VmoZOMFYxDi2WxGHsZWJHcwxRWnWTk1ZxR3BisjTjKU=";
   };
 
   build-system = [ setuptools ];
