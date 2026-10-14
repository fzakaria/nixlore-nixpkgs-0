From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-dotenv: 1.2.3 -> 1.2.4
Date: Wed, 14 Oct 2026 20:36:32 +0000
Message-ID: <574136.patch.034d9074cb04@nixpkgs.nixlore.dev>
In-Reply-To: <574136@nixpkgs.nixlore.dev>
References: <574136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574136/commits/034d9074cb0459ca894362e0f1dc7f662c9f0897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/theskumar/python-dotenv/compare/v1.2.3...v1.2.4

Changelog: https://github.com/theskumar/python-dotenv/blob/v1.2.4/CHANGELOG.md
---
 pkgs/development/python-modules/python-dotenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index a61a543cd199..5484ec1ed413 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "python-dotenv";
-  version = "1.2.3";
+  version = "1.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theskumar";
     repo = "python-dotenv";
     tag = "v${version}";
-    hash = "sha256-SfLmKAvMRbeNJOwTYiPf4dAXLxXLnwkDIRex4hai0j0=";
+    hash = "sha256-nwGqNdc34SblZXamtzpZKVUJNbgXlGSnPFfYOsxqMWU=";
   };
 
   build-system = [ setuptools ];
