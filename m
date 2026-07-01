From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.supervision: 0.29.0.post0 -> 0.29.1
Date: Wed, 01 Jul 2026 02:38:29 +0000
Message-ID: <537270.patch.9f52f2af4c17@nixpkgs.nixlore.dev>
In-Reply-To: <537270@nixpkgs.nixlore.dev>
References: <537270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537270/commits/9f52f2af4c174538064dc416b7ce9037ae68f4cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supervision/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
index 86ce283c7c2c..bdcad6fee788 100644
--- a/pkgs/development/python-modules/supervision/default.nix
+++ b/pkgs/development/python-modules/supervision/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "supervision";
-  version = "0.29.0.post0";
+  version = "0.29.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "roboflow";
     repo = "supervision";
     tag = finalAttrs.version;
-    hash = "sha256-Pug95Srb8dv+3QctaZzF5Gz88eaOmlw4OkZWI7QFsXI=";
+    hash = "sha256-rDRdoiOfE6n/ZHAxI09cdJbsHwHU8MY9eAVP0J6B2ZA=";
   };
 
   build-system = [
