From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.nicegui: 3.6.1 -> 3.7.1
Date: Mon, 09 Feb 2026 00:20:23 +0000
Message-ID: <488530.patch.5b1eefc30094@nixpkgs.nixlore.dev>
In-Reply-To: <488530@nixpkgs.nixlore.dev>
References: <488530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488530/commits/5b1eefc30094b2a73cf3308be51902a293ba65c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v3.7.1
---
 pkgs/development/python-modules/nicegui/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 287d71e36deb..4db5c9ee06aa 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -43,17 +43,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nicegui";
-  version = "3.6.1";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-umM2ffkiXWJVU2i17fbtnd+ghEt0uVzop9fNhaRTCWM=";
+    hash = "sha256-+hZUGRHK51x4nlcbOOGbW15U6YZgKsxuzZPBad9mjXA=";
   };
 
-  pythonRelaxDeps = [ "requests" ];
+  pythonRelaxDeps = [
+    "orjson"
+    "requests"
+  ];
 
   build-system = [
     poetry-core
