From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.tuya-device-sharing-sdk: 0.2.5 -> 0.2.6
Date: Sat, 06 Dec 2025 00:18:44 +0000
Message-ID: <468272.patch.753477391a4e@nixpkgs.nixlore.dev>
In-Reply-To: <468272@nixpkgs.nixlore.dev>
References: <468272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468272/commits/753477391a4e36cf7652465d705711ddf11852a7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-device-sharing-sdk/default.nix     | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index a2d7027b1a45..9b2555846ec2 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -9,7 +9,7 @@
 }:
 let
   pname = "tuya-device-sharing-sdk";
-  version = "0.2.5";
+  version = "0.2.6";
 in
 buildPythonPackage {
   inherit pname version;
@@ -20,8 +20,9 @@ buildPythonPackage {
     repo = "tuya-device-sharing-sdk";
     # no tags on GitHub: https://github.com/tuya/tuya-device-sharing-sdk/issues/2
     # no sdist on PyPI: https://github.com/tuya/tuya-device-sharing-sdk/issues/41
-    rev = "b2156585daefa39fcd2feff964e9be53124697f1";
-    hash = "sha256-ypAS8tzO4Wyc8pVjSiGaNNl+2fkFNcC3Ftql3l2B8k8=";
+    # check the dev branch for new changes
+    rev = "86c0510e7229b9cf41b2bae57f3557a4d83c1928";
+    hash = "sha256-nL7lr6HC+YpvmAdTnR6hzzn+9MEgzHkyzZuwjzsFHV0=";
   };
 
   build-system = [ setuptools ];
