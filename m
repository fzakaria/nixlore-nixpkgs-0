From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sensai-utils: 1.4.0 -> 1.5.0
Date: Mon, 04 Aug 2025 23:03:17 +0000
Message-ID: <431049.patch.613deeb1daea@nixpkgs.nixlore.dev>
In-Reply-To: <431049@nixpkgs.nixlore.dev>
References: <431049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431049/commits/613deeb1daea114db3ed967913b45ad6d3c1e13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sensai-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sensai-utils/default.nix b/pkgs/development/python-modules/sensai-utils/default.nix
index d28c835eb540..34860d2885b4 100644
--- a/pkgs/development/python-modules/sensai-utils/default.nix
+++ b/pkgs/development/python-modules/sensai-utils/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "sensai-utils";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "opcode81";
     repo = "sensAI-utils";
     tag = "v${version}";
-    hash = "sha256-XgZv76tLeTRCvNptasp8EiU2DC+HWkc1xhlCA+YiUZY=";
+    hash = "sha256-bAbgamJjB+NpPnZHqYOrOhatGGgjzy558BrF3GwHOHE=";
   };
 
   build-system = [ setuptools ];
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Utilities from sensAI, the Python library for sensible AI";
     homepage = "https://github.com/opcode81/sensAI-utils";
-    changelog = "https://github.com/opcode81/sensAI-utils/releases/tag/v${version}";
+    changelog = "https://github.com/opcode81/sensAI-utils/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ derdennisop ];
   };
