From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.zabbix-utils: remove disabled
Date: Fri, 19 Dec 2025 23:06:32 +0000
Message-ID: <472542.patch.8489766554e1@nixpkgs.nixlore.dev>
In-Reply-To: <472542@nixpkgs.nixlore.dev>
References: <472542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472542/commits/8489766554e1043c338206330e499554072bc719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zabbix-utils/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/zabbix-utils/default.nix b/pkgs/development/python-modules/zabbix-utils/default.nix
index ae5a76062317..a6cc3ecaea6d 100644
--- a/pkgs/development/python-modules/zabbix-utils/default.nix
+++ b/pkgs/development/python-modules/zabbix-utils/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "2.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "zabbix";
     repo = "python-zabbix-utils";
