From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prowlpy: 2.0.0 -> 2.0.1
Date: Thu, 21 May 2026 15:28:38 +0000
Message-ID: <522692.patch.782273bd1da7@nixpkgs.nixlore.dev>
In-Reply-To: <522692@nixpkgs.nixlore.dev>
References: <522692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522692/commits/782273bd1da7df2dd1e389013f2c5416c8af4b13
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OMEGARAZER/prowlpy/compare/v2.0.0...v2.0.1

Changelog: https://github.com/OMEGARAZER/prowlpy/blob/v2.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/prowlpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index c4cd08413856..873431d3072e 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "prowlpy";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
     tag = "v${version}";
-    hash = "sha256-S+hhZndOb5O9okrrnXGt7D0N4VRIThbMN1LYVPGzFy8=";
+    hash = "sha256-92r1E/dsXLRzaLXQdahXAPCmSG4T1Ihh/eDFDG3GlmY=";
   };
 
   build-system = [ setuptools ];
