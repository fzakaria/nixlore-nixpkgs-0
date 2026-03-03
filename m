From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aiohomematic-config: 2026.2.10 -> 2026.3.0
Date: Tue, 03 Mar 2026 21:55:57 +0000
Message-ID: <496352.patch.285f3e5a20aa@nixpkgs.nixlore.dev>
In-Reply-To: <496352@nixpkgs.nixlore.dev>
References: <496352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496352/commits/285f3e5a20aa5b6d090305c4684c9492debec989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.2.10...2026.3.0

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.3.0/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index a5da572ad6cb..f0df6f49dfff 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.2.10";
+  version = "2026.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-gb6cxo2gTQU95G76YE46/U1O0Tmj1CRq0+lMLkDQzfg=";
+    hash = "sha256-lIvyFS/m1TwAj8und8EoX2E9ngM4rUw9BkfpETuwUGc=";
   };
 
   build-system = [ setuptools ];
