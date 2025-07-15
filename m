From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-logging: 1.5.0-rc0 -> 1.5.1
Date: Tue, 15 Jul 2025 22:06:30 +0000
Message-ID: <425594.patch.496e987cc5c9@nixpkgs.nixlore.dev>
In-Reply-To: <425594@nixpkgs.nixlore.dev>
References: <425594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425594/commits/496e987cc5c9935da385b7a3f5a93d9d166da6e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-logging/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
index c9819c2487e9..0663b6d61635 100644
--- a/pkgs/development/python-modules/json-logging/default.nix
+++ b/pkgs/development/python-modules/json-logging/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "json-logging";
-  version = "1.5.0-rc0";
+  version = "1.5.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "bobbui";
     repo = "json-logging-python";
     tag = version;
-    hash = "sha256-WOAEY1pONH+Gx1b8zHZDMNgJJSn7jvMO60LYTA8z/dE=";
+    hash = "sha256-r2ttPFvlN+hqMxBLPkr5hOz0UKNX4NRoXmLMXhTZ/VY=";
   };
 
   # The logging module introduced the `taskName` field in Python 3.12, which the tests don't expect
@@ -67,7 +67,7 @@ buildPythonPackage rec {
       infrastructure such as ELK, EFK, AWS Cloudwatch, GCP Stackdriver.
     '';
     homepage = "https://github.com/bobbui/json-logging-python";
-    changelog = "https://github.com/bobbui/json-logging-python/releases/tag/${version}";
+    changelog = "https://github.com/bobbui/json-logging-python/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = [ ];
   };
