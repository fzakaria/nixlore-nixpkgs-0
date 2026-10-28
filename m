From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.65.1 -> 0.66.0
Date: Wed, 28 Oct 2026 22:47:13 +0000
Message-ID: <580272.patch.490d5d167af8@nixpkgs.nixlore.dev>
In-Reply-To: <580272@nixpkgs.nixlore.dev>
References: <580272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580272/commits/490d5d167af8da28985a437a8aed85b0a26cef12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/josegonzalez/python-github-backup/compare/0.65.1...0.66.0

Changelog: https://github.com/josegonzalez/python-github-backup/blob/0.66.0/CHANGES.rst
---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index 057dc5dd343b..0a465643fcec 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "github-backup";
-  version = "0.65.1";
+  version = "0.66.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = finalAttrs.version;
-    hash = "sha256-p3EdOVrwegx8dOJFmBUUpSAbk3ONZbrTgmQut/bxgJ0=";
+    hash = "sha256-emVs9p2cBWG9TCVY0sewx0HW+mB8ExIoFaSVk66u+h0=";
   };
 
   build-system = with python3Packages; [
