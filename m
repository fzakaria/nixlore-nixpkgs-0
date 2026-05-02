From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: 0.4.7 -> 0.4.9
Date: Sat, 02 May 2026 22:10:34 +0000
Message-ID: <515977.patch.0f18e852b2ab@nixpkgs.nixlore.dev>
In-Reply-To: <515977@nixpkgs.nixlore.dev>
References: <515977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515977/commits/0f18e852b2ab4697aa7101a33bd1357d7b3620c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytr-org/pytr/compare/v0.4.7...v0.4.9

Changelog: https://github.com/pytr-org/pytr/releases/tag/v0.4.9
---
 pkgs/by-name/py/pytr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
index 7adb5efa55e6..49c905775d6a 100644
--- a/pkgs/by-name/py/pytr/package.nix
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pytr";
-  version = "0.4.7";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytr-org";
     repo = "pytr";
     tag = "v${version}";
-    hash = "sha256-+GIjNtlg9q125jf8p5AyE1F+lT0mfqQaSJbusp0kRmo=";
+    hash = "sha256-W6OtXK9c8NV8wIhvaym2tAg6UNJtCEPk1mt5VB0+Rkg=";
   };
 
   build-system = with python3Packages; [
@@ -30,9 +30,9 @@ python3Packages.buildPythonApplication rec {
     coloredlogs
     cryptography
     curl-cffi
-    ecdsa
     packaging
     pathvalidate
+    playwright
     pygments
     requests-futures
     shtab
