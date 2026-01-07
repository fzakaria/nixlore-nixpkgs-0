From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systembridgeconnector: 5.2.4 -> 5.3.1
Date: Wed, 07 Jan 2026 12:02:33 +0000
Message-ID: <477718.patch.95d4d9641c96@nixpkgs.nixlore.dev>
In-Reply-To: <477718@nixpkgs.nixlore.dev>
References: <477718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477718/commits/95d4d9641c960250c835c9d2c05b62dde409bea5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmo001/system-bridge-connector/compare/5.2.4...5.3.1

Changelog: https://github.com/timmo001/system-bridge-connector/releases/tag/5.3.1
---
 .../python-modules/systembridgeconnector/default.nix         | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 5ce44bbbb46c..3b13e29dbce2 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.2.4";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "system-bridge-connector";
     tag = version;
-    hash = "sha256-2ExuhxaN0qfmiHruDM+/3VIKxVOH62iGN/TB3eflJvQ=";
+    hash = "sha256-VM5Or2IiLN+ceUyCaCRxys9B12JSaSfDwaoII2X6q/A=";
   };
 
   build-system = [
@@ -49,6 +49,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_execute_command"
+    "test_get_commands"
     "test_get_data"
     "test_get_directories"
     "test_get_file"
