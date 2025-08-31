From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crontab: 3.2.0 -> 3.3.0
Date: Sun, 31 Aug 2025 03:35:57 +0000
Message-ID: <438791.patch.8a4752b7cf4a@nixpkgs.nixlore.dev>
In-Reply-To: <438791@nixpkgs.nixlore.dev>
References: <438791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438791/commits/8a4752b7cf4a63c861389b3fc0ce0a872daa4fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crontab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crontab/default.nix b/pkgs/development/python-modules/crontab/default.nix
index 31cbafc2c8a4..990cdb15a681 100644
--- a/pkgs/development/python-modules/crontab/default.nix
+++ b/pkgs/development/python-modules/crontab/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "crontab";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "doctormo";
     repo = "python-crontab";
     rev = "refs/tags/v${version}";
-    hash = "sha256-OZalqh/A4pBM1Hat4t76Odk2cTmKLwaHGY7pndgIgss=";
+    hash = "sha256-eJXtvTRwokbewWrTArHJ2FXGDLvlkGA/5ZZR01koMW8=";
   };
 
   build-system = [ setuptools ];
