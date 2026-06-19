From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-zboss: 2.0.1 -> 2.0.3
Date: Fri, 19 Jun 2026 03:31:33 +0000
Message-ID: <533172.patch.b6fba3aaf2a7@nixpkgs.nixlore.dev>
In-Reply-To: <533172@nixpkgs.nixlore.dev>
References: <533172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533172/commits/b6fba3aaf2a7ba838ff268d4ef7976db1301661d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kardia-as/zigpy-zboss/compare/v2.0.1...v2.0.3

Changelog: https://github.com/kardia-as/zigpy-zboss/releases/tag/v2.0.3
---
 pkgs/development/python-modules/zigpy-zboss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-zboss/default.nix b/pkgs/development/python-modules/zigpy-zboss/default.nix
index 980b2855446d..0ce206baa4dd 100644
--- a/pkgs/development/python-modules/zigpy-zboss/default.nix
+++ b/pkgs/development/python-modules/zigpy-zboss/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy-zboss";
-  version = "2.0.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kardia-as";
     repo = "zigpy-zboss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wG2lDj6bIx1HrKfvZbtf9aqfmv6E25S/ihYtQGs0guM=";
+    hash = "sha256-NXla0X1WUg07Px/ZYrmldfXEqYJ/xIryz79/QMiDVn8=";
   };
 
   build-system = [ setuptools ];
