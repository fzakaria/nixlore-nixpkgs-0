From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.cfn-lint: 1.41.0 -> 1.43.4
Date: Sun, 25 Jan 2026 22:14:41 +0000
Message-ID: <483780.patch.b9d0c79a9896@nixpkgs.nixlore.dev>
In-Reply-To: <483780@nixpkgs.nixlore.dev>
References: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780/commits/b9d0c79a98960e15d9f3a18dfdf0a2407a915f6f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws-cloudformation/cfn-lint/compare/v1.41.0...v1.43.4

Changelog: https://github.com/aws-cloudformation/cfn-lint/blob/v1.43.4/CHANGELOG.md
---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 0dc9f9919f0f..1ccc4a866fd3 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.41.0";
+  version = "1.43.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     tag = "v${version}";
-    hash = "sha256-AudCeFMbCQucANLLAknCKC7gzi0vvFh9c9k7ll0a1MM=";
+    hash = "sha256-1EXnss4Oe40+OuqD45l7regSZaoudy2WyGQuaXN/LEM=";
   };
 
   build-system = [ setuptools ];
