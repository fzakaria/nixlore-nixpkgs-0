From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mysql-connector-python: 9.7.0 -> 26.7.0
Date: Wed, 29 Jul 2026 17:12:06 +0000
Message-ID: <547150.patch.ece1f6d92ff5@nixpkgs.nixlore.dev>
In-Reply-To: <547150@nixpkgs.nixlore.dev>
References: <547150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547150/commits/ece1f6d92ff5f6a19a9c1adb2387c89757d2af29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mysql-connector-python/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mysql-connector-python/default.nix b/pkgs/development/python-modules/mysql-connector-python/default.nix
index 162a7bea75aa..07b3c077f025 100644
--- a/pkgs/development/python-modules/mysql-connector-python/default.nix
+++ b/pkgs/development/python-modules/mysql-connector-python/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "mysql-connector-python";
-  version = "9.7.0";
+  version = "26.7.0";
   format = "setuptools";
 
   setupPyBuildFlags = [
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "mysql";
     repo = "mysql-connector-python";
     tag = version;
-    hash = "sha256-D4aAkdIfAcsQumjROA6/+KB6CcjVYcq7yo4FeVUZtX0=";
+    hash = "sha256-om4YSh4pHDjs7VrflkLq2+lY79F9uapJl1ktz40Hmrg=";
   };
 
   sourceRoot = "${src.name}/mysql-connector-python";
