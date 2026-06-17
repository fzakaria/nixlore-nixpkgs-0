From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.atopile-easyeda2kicad: 0.9.7 -> 0.9.9
Date: Wed, 17 Jun 2026 22:51:54 +0000
Message-ID: <532805.patch.a6bf510d99c7@nixpkgs.nixlore.dev>
In-Reply-To: <532805@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805/commits/a6bf510d99c7faee00c214480e0bd0c4d1a1d5a9
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/atopile-easyeda2kicad/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
index 1ce95caf891f..949b631899b1 100644
--- a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
+++ b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
@@ -8,6 +8,7 @@
   hatch-vcs,
 
   # dependencies
+  fake-useragent,
   httpx,
   pydantic,
   truststore,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "atopile-easyeda2kicad";
-  version = "0.9.7";
+  version = "0.9.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "easyeda2kicad.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l5ecNNu9vu073aK85F+tOSodEHk2wso95RYXk9DyTFo=";
+    hash = "sha256-63y8bbb5x0QatCB1z0WYjqis3FA45Q2DRtkXOnBvhqc=";
   };
 
   build-system = [
@@ -31,6 +32,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    fake-useragent
     httpx
     pydantic
     truststore
