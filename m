From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.aiohomematic-config: 2026.8.1 -> 2026.10.1
Date: Fri, 16 Oct 2026 17:48:42 +0000
Message-ID: <574921.patch.ca2eec13791d@nixpkgs.nixlore.dev>
In-Reply-To: <574921@nixpkgs.nixlore.dev>
References: <574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574921/commits/ca2eec13791d0966ab2344540027352b37b65d23
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.8.1...2026.10.1

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.10.1/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 52d2be67fd4f..15eb3f94558f 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.8.1";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-Rype4Ojs74mvKwN1e/E+NuUxFknS8HTlyIxcW82x3KY=";
+    hash = "sha256-cZVq5IlVkKOaX+A5zEy1Cf78TmcUgzYIO2BzHDPJ0So=";
   };
 
   build-system = [ setuptools ];
