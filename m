From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovodafone: 3.3.12 -> 3.3.13
Date: Sun, 22 Nov 2026 11:20:27 +0000
Message-ID: <591703.patch.485ab790200d@nixpkgs.nixlore.dev>
In-Reply-To: <591703@nixpkgs.nixlore.dev>
References: <591703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591703/commits/485ab790200d782a491696043a20a5b850169a50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aiovodafone/compare/v3.3.12...v3.3.13

Changelog: https://github.com/chemelli74/aiovodafone/blob/v3.3.13/CHANGELOG.md
---
 pkgs/development/python-modules/aiovodafone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index 03a5d1431c2f..3ccb509ae0ab 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovodafone";
-  version = "3.3.12";
+  version = "3.3.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bM6DLHTkwNEXgLHAZsSwrIhgxoJ0RhUc4K+ilczJaV0=";
+    hash = "sha256-ibeatENXzIiFNnD0OktlmNiDEld6GcIUtf3n2Vjw6vs=";
   };
 
   postPatch = ''
