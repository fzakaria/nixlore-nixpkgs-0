From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.17.0 -> 7.17.2
Date: Mon, 09 Nov 2026 18:57:17 +0000
Message-ID: <585637.patch.7473dab9dfbb@nixpkgs.nixlore.dev>
In-Reply-To: <585637@nixpkgs.nixlore.dev>
References: <585637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585637/commits/7473dab9dfbbfa35829fbe1238e1e795bfe0a9e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.17.0...7.17.2

Changelog: https://github.com/coveragepy/coveragepy/blob/7.17.2/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index e1b147219543..eae18ec9d29a 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.17.0";
+  version = "7.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-kTWGKDweAIALJ687Ys0/4JrDbDiNpTmYdBZSBHuytEY=";
+    hash = "sha256-w6S0Kj9VwID1o3dJL/DO64MZ3koFipGs5989y6s8hyo=";
   };
 
   build-system = [ setuptools ];
