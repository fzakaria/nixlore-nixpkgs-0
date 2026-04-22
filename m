From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dotenv: 1.2.1 -> 1.2.2
Date: Wed, 22 Apr 2026 21:56:29 +0000
Message-ID: <512555.patch.c4d4f2099fc7@nixpkgs.nixlore.dev>
In-Reply-To: <512555@nixpkgs.nixlore.dev>
References: <512555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512555/commits/c4d4f2099fc7c594e4eecb9061631895432d66aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/theskumar/python-dotenv/compare/v1.2.1...v1.2.2

Changelog: https://github.com/theskumar/python-dotenv/blob/v1.2.2/CHANGELOG.md
---
 pkgs/development/python-modules/python-dotenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index a9f0c71dbe7b..45c24cabc838 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "python-dotenv";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theskumar";
     repo = "python-dotenv";
     tag = "v${version}";
-    hash = "sha256-YOwe/MHIyGdt6JqiwXwYi1cYxyPkGsBdUhjoG2Ks0y0=";
+    hash = "sha256-MoBt3QsY5u3r852MtVWZS9tFXpyK8aRZlLG3rpzIVrY=";
   };
 
   build-system = [ setuptools ];
