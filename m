From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.openccu-data: 2026.9.0 -> 2026.9.1
Date: Fri, 16 Oct 2026 17:48:44 +0000
Message-ID: <574921.patch.0673f18f4fae@nixpkgs.nixlore.dev>
In-Reply-To: <574921@nixpkgs.nixlore.dev>
References: <574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574921/commits/0673f18f4faed88813dc22c7ff197d21e2fcdf86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-data/compare/2026.9.0...2026.9.1

Changelog: https://github.com/SukramJ/openccu-data/blob/2026.9.1/changelog.md
---
 pkgs/development/python-modules/openccu-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-data/default.nix b/pkgs/development/python-modules/openccu-data/default.nix
index 2a81cf9d3142..d404de57f5c4 100644
--- a/pkgs/development/python-modules/openccu-data/default.nix
+++ b/pkgs/development/python-modules/openccu-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-data";
-  version = "2026.9.0";
+  version = "2026.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-data";
     tag = finalAttrs.version;
-    hash = "sha256-B4vnPcceT7XkRWFNmqV0QN1DI6+q64XNI5XYgWEV354=";
+    hash = "sha256-GfGsPib4uPS3i5sZXikFxSQ2BnBQsQwYCfy2PgIIQ1s=";
   };
 
   build-system = [ setuptools ];
