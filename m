From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.idasen-ha: 3.0.1 -> 3.0.2
Date: Wed, 04 Nov 2026 22:45:39 +0000
Message-ID: <583360.patch.f448020c1c52@nixpkgs.nixlore.dev>
In-Reply-To: <583360@nixpkgs.nixlore.dev>
References: <583360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583360/commits/f448020c1c52265745043d18d47c5f69581c0973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abmantis/idasen-ha/compare/3.0.1...3.0.2

Changelog: https://github.com/abmantis/idasen-ha/releases/tag/3.0.2
---
 pkgs/development/python-modules/idasen-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idasen-ha/default.nix b/pkgs/development/python-modules/idasen-ha/default.nix
index 2ec57da568d0..d21063116652 100644
--- a/pkgs/development/python-modules/idasen-ha/default.nix
+++ b/pkgs/development/python-modules/idasen-ha/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "idasen-ha";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abmantis";
     repo = "idasen-ha";
     tag = version;
-    hash = "sha256-Je7zwPkwAJ1gOWV8wL0utbqC+RkLB10B+IZUFoUFeY4=";
+    hash = "sha256-yTuHiLJX26D4QSUAqigrqs/83GVlqmUvpL2hrfWoQPY=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
