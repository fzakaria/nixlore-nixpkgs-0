From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.poetry-core: 2.4.1 -> 2.5.0
Date: Fri, 16 Oct 2026 20:19:29 +0000
Message-ID: <574968.patch.604d23557e44@nixpkgs.nixlore.dev>
In-Reply-To: <574968@nixpkgs.nixlore.dev>
References: <574968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574968/commits/604d23557e4430a87d6d6343a607dfa62960ed5b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry-core/compare/2.4.1...2.5.0

Changelog: https://github.com/python-poetry/poetry-core/blob/2.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/poetry-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 258f826779bc..06c976a099b1 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "poetry-core";
-  version = "2.4.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry-core";
     tag = finalAttrs.version;
-    hash = "sha256-Io2VpLxnJesO4QohsunD7ogr87NiNjGeTmEl9wFswkw=";
+    hash = "sha256-KEjdHHiXphtVqkq08VCSwmpw3r5SaDgftw1wxcujJPc=";
   };
 
   inherit doCheck;
