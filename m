From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiomqtt: 2.4.0 -> 2.5.0
Date: Wed, 07 Jan 2026 11:32:54 +0000
Message-ID: <477711.patch.50b1ee45bfaa@nixpkgs.nixlore.dev>
In-Reply-To: <477711@nixpkgs.nixlore.dev>
References: <477711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477711/commits/50b1ee45bfaa34bf297af0a624ebc3a1300057bf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbtinstruments/aiomqtt/compare/v2.4.0...v2.5.0

Changelog: https://github.com/sbtinstruments/aiomqtt/blob/v2.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiomqtt/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
index 7c9ef0ec9555..65fe2f03031a 100644
--- a/pkgs/development/python-modules/aiomqtt/default.nix
+++ b/pkgs/development/python-modules/aiomqtt/default.nix
@@ -6,21 +6,18 @@
   hatchling,
   paho-mqtt,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "aiomqtt";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "sbtinstruments";
     repo = "aiomqtt";
     tag = "v${version}";
-    hash = "sha256-b7kCLpJzZGx8YpC0M4O4fqFh3xP73CXFWbKaggD6bOI=";
+    hash = "sha256-S18jHHM1r077du/EO3WvCwLaYF70tIGdHatFxuTPhBs=";
   };
 
   build-system = [ hatchling ];
