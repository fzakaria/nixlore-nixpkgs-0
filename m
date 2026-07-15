From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.airly: re-enable previously-disabled tests
Date: Wed, 15 Jul 2026 05:02:33 +0000
Message-ID: <542073.patch.48bf81bcb4f4@nixpkgs.nixlore.dev>
In-Reply-To: <542073@nixpkgs.nixlore.dev>
References: <542073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542073/commits/48bf81bcb4f427f0ac5209392e2b9a77ef5c7a14
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airly/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/airly/default.nix b/pkgs/development/python-modules/airly/default.nix
index a6cd3381605f..9a3c57cb2c17 100644
--- a/pkgs/development/python-modules/airly/default.nix
+++ b/pkgs/development/python-modules/airly/default.nix
@@ -41,11 +41,6 @@ buildPythonPackage (finalAttrs: {
     cd tests
   '';
 
-  disabledTests = [
-    "InstallationsLoaderTestCase"
-    "MeasurementsSessionTestCase"
-  ];
-
   pythonImportsCheck = [ "airly" ];
 
   meta = {
