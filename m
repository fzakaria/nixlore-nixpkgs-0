From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.configargparse: 1.7.1 -> 1.7.2.dev0
Date: Fri, 29 Aug 2025 19:29:37 +0000
Message-ID: <438357.patch.b85fdf70c1ae@nixpkgs.nixlore.dev>
In-Reply-To: <438357@nixpkgs.nixlore.dev>
References: <438357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438357/commits/b85fdf70c1aedc4be3602e2164889661da29ee82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configargparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
index aa6531fdb91e..3554cc9b6c7c 100644
--- a/pkgs/development/python-modules/configargparse/default.nix
+++ b/pkgs/development/python-modules/configargparse/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "configargparse";
-  version = "1.7.1";
+  version = "1.7.2.dev0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "bw2";
     repo = "ConfigArgParse";
     tag = version;
-    hash = "sha256-wrWfQzr0smM83helOEJPbayrEpAtXJYYXIw4JnGLNho=";
+    hash = "sha256-9Iwx7sJ4BBag9FxZ87A4b3wGVxSQv+eNIAtXewjau9Q=";
   };
 
   optional-dependencies = {
