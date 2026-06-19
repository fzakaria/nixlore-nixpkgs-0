From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compit-inext-api: 0.8.0 -> 0.9.1
Date: Fri, 19 Jun 2026 03:36:27 +0000
Message-ID: <533174.patch.994b8e2e4480@nixpkgs.nixlore.dev>
In-Reply-To: <533174@nixpkgs.nixlore.dev>
References: <533174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533174/commits/994b8e2e4480be763dcbc1f2b661a8ad7dac8f25
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Przemko92/compit-inext-api/compare/0.8.0...0.9.1

Changelog: https://github.com/Przemko92/compit-inext-api/releases/tag/0.9.1
---
 pkgs/development/python-modules/compit-inext-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compit-inext-api/default.nix b/pkgs/development/python-modules/compit-inext-api/default.nix
index b1f9bfeb71ca..3eca109adc5e 100644
--- a/pkgs/development/python-modules/compit-inext-api/default.nix
+++ b/pkgs/development/python-modules/compit-inext-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "compit-inext-api";
-  version = "0.8.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Przemko92";
     repo = "compit-inext-api";
     tag = finalAttrs.version;
-    hash = "sha256-7FGB2Vh0BhRzZSv/K5jISSFAN4VmFm9Je4uB9hdXS7k=";
+    hash = "sha256-Me3bVTz9kZcuPgFM3/SZlcvw8LgqxQnXuLfY5lLhUeU=";
   };
 
   build-system = [ setuptools ];
