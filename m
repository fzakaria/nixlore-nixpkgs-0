From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.aiohomematic-config: 2026.10.1 -> 2026.11.1
Date: Sun, 29 Nov 2026 22:44:43 +0000
Message-ID: <595263.patch.6ac5abafb0ab@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/6ac5abafb0ab06c9b9384f020d49dab2057d831d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.10.1...2026.11.1

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.11.1/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 15eb3f94558f..96e75c6a3215 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.10.1";
+  version = "2026.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-cZVq5IlVkKOaX+A5zEy1Cf78TmcUgzYIO2BzHDPJ0So=";
+    hash = "sha256-KEEeTEz/5+QEk8IM6ZOGLuIC6MR8xrnntg3ef4mmc9M=";
   };
 
   build-system = [ setuptools ];
