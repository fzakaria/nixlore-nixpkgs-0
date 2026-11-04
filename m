From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.idasen: 0.13.1 -> 0.14.0
Date: Wed, 04 Nov 2026 22:45:38 +0000
Message-ID: <583360.patch.25a61978959b@nixpkgs.nixlore.dev>
In-Reply-To: <583360@nixpkgs.nixlore.dev>
References: <583360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583360/commits/25a61978959b368241f5c22fb1addee470f3f195
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/newAM/idasen/compare/v0.13.1...v0.14.0

Changelog: https://github.com/newAM/idasen/blob/v0.14.0/CHANGELOG.md
---
 pkgs/development/python-modules/idasen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idasen/default.nix b/pkgs/development/python-modules/idasen/default.nix
index 057c975b885e..301c3bdd5d47 100644
--- a/pkgs/development/python-modules/idasen/default.nix
+++ b/pkgs/development/python-modules/idasen/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idasen";
-  version = "0.13.1";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "newAM";
     repo = "idasen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ejKfXAVvHyWIkg06XqC2pKJjpPuOgHEciPzBb/TGiSU=";
+    hash = "sha256-COxI97ndHbAiIjRs78jyIN4la8n52wi1AyeXMVQXhA4=";
   };
 
   build-system = [ setuptools ];
