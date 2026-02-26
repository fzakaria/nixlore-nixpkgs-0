From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-iam-expand: 0.2.0 -> 0.3.0
Date: Thu, 26 Feb 2026 08:19:43 +0000
Message-ID: <494284.patch.41f4212207f6@nixpkgs.nixlore.dev>
In-Reply-To: <494284@nixpkgs.nixlore.dev>
References: <494284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494284/commits/41f4212207f6f1730acdcc89d6ca7f49d8d97793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/py-iam-expand/compare/0.2.0...0.3.0

Changelog: https://github.com/prowler-cloud/py-iam-expand/releases/tag/0.3.0
---
 pkgs/development/python-modules/py-iam-expand/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-iam-expand/default.nix b/pkgs/development/python-modules/py-iam-expand/default.nix
index 4b0ee718f0d3..a10ed9f0b855 100644
--- a/pkgs/development/python-modules/py-iam-expand/default.nix
+++ b/pkgs/development/python-modules/py-iam-expand/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "py-iam-expand";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "py-iam-expand";
     tag = version;
-    hash = "sha256-P6PWf7qkc/8/BeRycYgvFApIaUrbhKq4h718Nrs817U=";
+    hash = "sha256-qe3eph3bvVy6Yql76e/OecHAXggp/KNLG1k0iWy4K1w=";
   };
 
   build-system = [ poetry-core ];
