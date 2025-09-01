From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piccata: 2.0.2 -> 2.0.3
Date: Mon, 01 Sep 2025 13:07:10 +0000
Message-ID: <439182.patch.1f270c607c1d@nixpkgs.nixlore.dev>
In-Reply-To: <439182@nixpkgs.nixlore.dev>
References: <439182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439182/commits/1f270c607c1d87a18c3fa9ecc5dc48c66850a112
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/piccata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/piccata/default.nix b/pkgs/development/python-modules/piccata/default.nix
index dca63eba3497..afb29a24bb1c 100644
--- a/pkgs/development/python-modules/piccata/default.nix
+++ b/pkgs/development/python-modules/piccata/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "piccata";
-  version = "2.0.2";
+  version = "2.0.3";
   format = "setuptools";
 
   disabled = isPy27;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "NordicSemiconductor";
     repo = "piccata";
     tag = version;
-    hash = "sha256-Vuhwt+esTkvyEIRVYaRGvNMTAXVWBBv/6lpaxN5RrBA=";
+    hash = "sha256-wdfujQ8QYHZGFsnI0fQRSEI6sOCsDXj2FX0ZII5zmtA=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
