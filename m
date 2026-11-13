From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zabbix-utils: 2.0.4 -> 2.0.5
Date: Fri, 13 Nov 2026 21:27:09 +0000
Message-ID: <587851.patch.2a28f61e4f00@nixpkgs.nixlore.dev>
In-Reply-To: <587851@nixpkgs.nixlore.dev>
References: <587851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587851/commits/2a28f61e4f00bcc9431eb8d3c48c88ee82bf8dc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zabbix/python-zabbix-utils/compare/v2.0.4...v2.0.5

Changelog: https://github.com/zabbix/python-zabbix-utils/blob/v2.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/zabbix-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zabbix-utils/default.nix b/pkgs/development/python-modules/zabbix-utils/default.nix
index a6cc3ecaea6d..5c229d1343d8 100644
--- a/pkgs/development/python-modules/zabbix-utils/default.nix
+++ b/pkgs/development/python-modules/zabbix-utils/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "zabbix-utils";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zabbix";
     repo = "python-zabbix-utils";
     tag = "v${version}";
-    hash = "sha256-/9OTehMGELU70Y3ZU1ZB4/ODkI3UbfIXNQ7H/vTz6JE=";
+    hash = "sha256-B63WtgUMamSVtDJ5TI0uDZgQ3GJTouM3Jnqzg55zn8I=";
   };
 
   build-system = [ setuptools ];
