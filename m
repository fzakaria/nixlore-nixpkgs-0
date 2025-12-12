From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.medvol: 0.0.16 -> 0.0.17
Date: Fri, 12 Dec 2025 04:18:34 +0000
Message-ID: <470056.patch.73784fbaea5e@nixpkgs.nixlore.dev>
In-Reply-To: <470056@nixpkgs.nixlore.dev>
References: <470056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470056/commits/73784fbaea5e5223ceb62bba53da462ef4f3d895
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/medvol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
index 494653921650..d84be27050f6 100644
--- a/pkgs/development/python-modules/medvol/default.nix
+++ b/pkgs/development/python-modules/medvol/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "medvol";
-  version = "0.0.16";
+  version = "0.0.17";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "MIC-DKFZ";
     repo = "medvol";
     rev = "v${version}";
-    hash = "sha256-MMYBPyXXS6hTehyWUcvQso9HBLhWMGWzRDGSTtT1iZc=";
+    hash = "sha256-AuVTJvKalRXf/ObxXFk0aBVkqRffo4Ph5/LJ2vDK1nU=";
   };
 
   build-system = [ setuptools ];
