From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.16.2 -> 7.17.0
Date: Sun, 25 Oct 2026 16:01:12 +0000
Message-ID: <578868.patch.b4fe84988f75@nixpkgs.nixlore.dev>
In-Reply-To: <578868@nixpkgs.nixlore.dev>
References: <578868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578868/commits/b4fe84988f75a238f83f1c4b919c5903d2195e6e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.16.2...7.17.0

Changelog: https://github.com/coveragepy/coveragepy/blob/7.17.0/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 8160275dbec2..e1b147219543 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.16.2";
+  version = "7.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-pHzFXSmCwb7QfT5yj4l2L2cgsX/BIlZHzr3yM14xN58=";
+    hash = "sha256-kTWGKDweAIALJ687Ys0/4JrDbDiNpTmYdBZSBHuytEY=";
   };
 
   build-system = [ setuptools ];
