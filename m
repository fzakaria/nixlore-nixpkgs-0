From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloudsmith-api: 2.0.21 -> 2.0.22
Date: Mon, 27 Oct 2025 17:01:03 +0000
Message-ID: <456251.patch.5eb6fc46458d@nixpkgs.nixlore.dev>
In-Reply-To: <456251@nixpkgs.nixlore.dev>
References: <456251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456251/commits/5eb6fc46458d879a4f11c63a37151b3a347797cd
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudsmith-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
index 237fa9cc886b..0c5b3b3c1152 100644
--- a/pkgs/development/python-modules/cloudsmith-api/default.nix
+++ b/pkgs/development/python-modules/cloudsmith-api/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "cloudsmith-api";
-  version = "2.0.21";
+  version = "2.0.22";
   format = "wheel";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "cloudsmith_api";
     inherit format version;
-    hash = "sha256-tReoNsSg90wReH/SVa2LAdy5q7DCnWJwnamisPkIuXs=";
+    hash = "sha256-FZcDjrK5+oHC3dVBSXf+txW6hofP6OkmkjO4NJF05YQ=";
   };
 
   propagatedBuildInputs = [
