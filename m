From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-jsonpath: 2.0.2 -> 2.1.0
Date: Mon, 29 Jun 2026 04:22:56 +0000
Message-ID: <536527.patch.5660de0ab14f@nixpkgs.nixlore.dev>
In-Reply-To: <536527@nixpkgs.nixlore.dev>
References: <536527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536527/commits/5660de0ab14f293dfb0a83848fb16a75e9563f15
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jg-rp/python-jsonpath/compare/v2.0.2...v2.1.0

Changelog: https://github.com/jg-rp/python-jsonpath/blob/v2.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-jsonpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonpath/default.nix b/pkgs/development/python-modules/python-jsonpath/default.nix
index 587425be0b6a..688259fd6f46 100644
--- a/pkgs/development/python-modules/python-jsonpath/default.nix
+++ b/pkgs/development/python-modules/python-jsonpath/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "python-jsonpath";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "python-jsonpath";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-eVypnFeqFW2WJfCinWXJulVtxaFpNomK2tZNbmxsxrY=";
+    hash = "sha256-2AV+X3Vs+pYi3Iv7zy9/nXna5PgrofHmrH0xyaumZWk=";
   };
 
   build-system = [ hatchling ];
