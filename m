From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/76] python3Packages.victron-ble-ha-parser: 0.6.2 -> 0.6.3
Date: Mon, 30 Mar 2026 05:26:55 +0000
Message-ID: <504899.patch.7f3df3dc4251@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/7f3df3dc42511d544f7163c178c2af9c911833f2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rajlaud/victron-ble-ha-parser/compare/v0.6.2...v0.6.3

Changelog: https://github.com/rajlaud/victron-ble-ha-parser/releases/tag/v0.6.3
---
 .../python-modules/victron-ble-ha-parser/default.nix      | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
index 9b33483ae634..e8cd7406c3d8 100644
--- a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
+++ b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
@@ -10,22 +10,18 @@
 
 buildPythonPackage rec {
   pname = "victron-ble-ha-parser";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "victron-ble-ha-parser";
     tag = "v${version}";
-    hash = "sha256-CwixmpjLxZX858u/JRt6UtJQNh8wFAZd9g/xgqZzrEs=";
+    hash = "sha256-wSkTIX1TTP2geU7bgsdJj6Nv5SIGgd6k84G7tRCo3O0=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "victron-ble"
-  ];
-
   dependencies = [
     bluetooth-sensor-state-data
     sensor-state-data
