From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] python3Packages.aiovodafone: 3.3.13 -> 3.3.14
Date: Mon, 23 Nov 2026 23:07:31 +0000
Message-ID: <592317.patch.17abfe3f32ab@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/17abfe3f32ab5c3bd6c6531f4d7ea156c2a7e5a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chemelli74/aiovodafone/blob/v3.3.14/CHANGELOG.md
---
 pkgs/development/python-modules/aiovodafone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index 3ccb509ae0ab..98eebff6734f 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovodafone";
-  version = "3.3.13";
+  version = "3.3.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ibeatENXzIiFNnD0OktlmNiDEld6GcIUtf3n2Vjw6vs=";
+    hash = "sha256-pzEqiQvc3B4izPRbssEJoo3Kuwp7RSy2fOSP13l1xIw=";
   };
 
   postPatch = ''
