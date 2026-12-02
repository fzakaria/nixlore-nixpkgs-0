From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Wed, 02 Dec 2026 08:39:57 +0000
Message-ID: <596495.patch.602933fd1b53@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495/commits/602933fd1b5340743810233eb22168b183814155
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v5.5.3...v5.6.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v5.6.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index ef5183a18af1..e560e8049c09 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.5.3";
+  version = "5.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4/Qgnpb/s0pzkmhrW6TBesu0PH/2Ewrbfhx4+2dXNWs=";
+    hash = "sha256-WOzx1zSYEaxR6aIvLbg2Wz2MZKIXue06Gbg1mA0N6Ck=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
