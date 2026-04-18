From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.satel-integra: 1.1.0 -> 1.2.1
Date: Sat, 18 Apr 2026 02:01:18 +0000
Message-ID: <511063.patch.105ab0dcbfd9@nixpkgs.nixlore.dev>
In-Reply-To: <511063@nixpkgs.nixlore.dev>
References: <511063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511063/commits/105ab0dcbfd9f5fd313544d449d5f849f67acccf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c-soft/satel_integra/compare/1.1.0...1.2.1

Changelog: https://github.com/c-soft/satel_integra/releases/tag/1.2.1
---
 pkgs/development/python-modules/satel-integra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/satel-integra/default.nix b/pkgs/development/python-modules/satel-integra/default.nix
index 0f267f90fab9..0c0eeec32372 100644
--- a/pkgs/development/python-modules/satel-integra/default.nix
+++ b/pkgs/development/python-modules/satel-integra/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "satel-integra";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "c-soft";
     repo = "satel_integra";
     tag = version;
-    hash = "sha256-fuSkLJDxrTgOWYwde1mAwFebYuTA3gsZmxONxgd4bhc=";
+    hash = "sha256-haSCSWLHEvd4AUXMvopYjFdEXQ2u6IGrT7q3sY711PQ=";
   };
 
   build-system = [
