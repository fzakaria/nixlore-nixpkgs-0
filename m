From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.md2pdf: 3.1.0 -> 3.1.1
Date: Wed, 01 Apr 2026 17:10:26 +0000
Message-ID: <505746.patch.edc78b412962@nixpkgs.nixlore.dev>
In-Reply-To: <505746@nixpkgs.nixlore.dev>
References: <505746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505746/commits/edc78b412962fa046a81680122a182300f11adfa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmaupetit/md2pdf/compare/v3.1.0...v3.1.1

Changelog: https://github.com/jmaupetit/md2pdf/blob/v3.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/md2pdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/md2pdf/default.nix b/pkgs/development/python-modules/md2pdf/default.nix
index ba17df6e1393..c898ab22b992 100644
--- a/pkgs/development/python-modules/md2pdf/default.nix
+++ b/pkgs/development/python-modules/md2pdf/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "md2pdf";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmaupetit";
     repo = "md2pdf";
     tag = "v${version}";
-    hash = "sha256-ksccl9K0o0mZleyLe1K1ob78W2MKZksTFtu6/dZUWeg=";
+    hash = "sha256-EZIiuyy2FhHgpCh95/KbYfQpxyPQfDHnB/Q5yo2xVac=";
   };
 
   build-system = [ hatchling ];
