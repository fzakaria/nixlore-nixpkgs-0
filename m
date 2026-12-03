From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.pyimouapi: 1.4.4 -> 1.4.5
Date: Thu, 03 Dec 2026 01:25:29 +0000
Message-ID: <596878.patch.4221b89490d0@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/4221b89490d0187135a7c12a53e30a9803e44d94
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Imou-OpenPlatform/Py-Imou-Open-Api/compare/1.4.4...1.4.5

Changelog: https://github.com/Imou-OpenPlatform/Py-Imou-Open-Api/blob/1.4.5/CHANGELOG.md
---
 pkgs/development/python-modules/pyimouapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyimouapi/default.nix b/pkgs/development/python-modules/pyimouapi/default.nix
index 11c61dbbadac..35c728307d04 100644
--- a/pkgs/development/python-modules/pyimouapi/default.nix
+++ b/pkgs/development/python-modules/pyimouapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyimouapi";
-  version = "1.4.4";
+  version = "1.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Imou-OpenPlatform";
     repo = "Py-Imou-Open-Api";
     tag = finalAttrs.version;
-    hash = "sha256-FuxGSc7RT4f5A40/6VBu+FG8pPdSMQelMwXd1TAPVcU=";
+    hash = "sha256-G7JJphO+glvCBL0eYkz3c11/+dUc7I5WnUYi2A6FqGU=";
   };
 
   build-system = [ setuptools ];
