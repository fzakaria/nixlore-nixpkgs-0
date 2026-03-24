From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.oralb-ble: 1.0.2 -> 1.1.0
Date: Tue, 24 Mar 2026 19:40:48 +0000
Message-ID: <503130.patch.c0ffb4a8604f@nixpkgs.nixlore.dev>
In-Reply-To: <503130@nixpkgs.nixlore.dev>
References: <503130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503130/commits/c0ffb4a8604f27e90bc7c54c937ca0de4c7b2b18
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/oralb-ble/compare/v1.0.2...v1.1.0

Changelog: https://github.com/Bluetooth-Devices/oralb-ble/releases/tag/v1.1.0
---
 pkgs/development/python-modules/oralb-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oralb-ble/default.nix b/pkgs/development/python-modules/oralb-ble/default.nix
index 2bfb3795fb0f..caa5fa90267f 100644
--- a/pkgs/development/python-modules/oralb-ble/default.nix
+++ b/pkgs/development/python-modules/oralb-ble/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "oralb-ble";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "oralb-ble";
     tag = "v${version}";
-    hash = "sha256-NKNglslwEltThQ3fto++WNYRyjWVt9UmsFmps651dpM=";
+    hash = "sha256-XAfeJLM4Uw/sEbDhXcNuyHV/m4k9DlIwFt+gP8DsgJ4=";
   };
 
   build-system = [ poetry-core ];
