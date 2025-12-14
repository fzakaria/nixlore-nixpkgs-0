From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.zabbix-utils: 2.0.3 -> 2.0.4
Date: Sun, 14 Dec 2025 03:00:48 +0000
Message-ID: <470595.patch.5d9ea8caac0d@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/5d9ea8caac0dda3bc216047d29943b8a59e431b7
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zabbix-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zabbix-utils/default.nix b/pkgs/development/python-modules/zabbix-utils/default.nix
index b140c45b0802..ae5a76062317 100644
--- a/pkgs/development/python-modules/zabbix-utils/default.nix
+++ b/pkgs/development/python-modules/zabbix-utils/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "zabbix-utils";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "zabbix";
     repo = "python-zabbix-utils";
     tag = "v${version}";
-    hash = "sha256-VEL7vAIodxFdw3XEjL0nSQL49RiaxfZdS+HcYUzxgho=";
+    hash = "sha256-/9OTehMGELU70Y3ZU1ZB4/ODkI3UbfIXNQ7H/vTz6JE=";
   };
 
   build-system = [ setuptools ];
