From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.boto3-stubs: 1.43.95 -> 1.43.97
Date: Fri, 18 Sep 2026 06:52:49 +0000
Message-ID: <564460.patch.adb3abeedc10@nixpkgs.nixlore.dev>
In-Reply-To: <564460@nixpkgs.nixlore.dev>
References: <564460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564460/commits/adb3abeedc10e1648d26775d5e7cfd25a2c3f19e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d94de52be133..d3432dca6aab 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.95";
+  version = "1.43.97";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-bul4MnCeth4Ch3pOV169HHcPrT51Fll55p/eBiEuO+E=";
+    hash = "sha256-+6C+nq/36j7sZf7olaeMvjOnr+ZbedRyImsAvMRIt7w=";
   };
 
   build-system = [ setuptools ];
