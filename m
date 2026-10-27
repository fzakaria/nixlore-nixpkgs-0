From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip-api: 0.0.34 -> 0.0.35
Date: Tue, 27 Oct 2026 19:38:26 +0000
Message-ID: <579764.patch.9cd3b4a6f4ec@nixpkgs.nixlore.dev>
In-Reply-To: <579764@nixpkgs.nixlore.dev>
References: <579764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579764/commits/9cd3b4a6f4ec7ec452f4edf4ef99970ca14b1001
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/di/pip-api/compare/0.0.34...0.0.35

Changelog: https://github.com/di/pip-api/blob/0.0.35/CHANGELOG
---
 pkgs/development/python-modules/pip-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pip-api/default.nix b/pkgs/development/python-modules/pip-api/default.nix
index 5d4f315f5a1e..2a5af9e69257 100644
--- a/pkgs/development/python-modules/pip-api/default.nix
+++ b/pkgs/development/python-modules/pip-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pip-api";
-  version = "0.0.34";
+  version = "0.0.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "di";
     repo = "pip-api";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nmCP4hp+BsD80OBjerOu+QTBBExGHvn/v19od4V3ncI=";
+    tag = finalAttrs.version;
+    hash = "sha256-SAwpDwIapifLU8VEaf1JL9psO5h6/pVo8BrH40EFxuc=";
   };
 
   build-system = [ setuptools ];
