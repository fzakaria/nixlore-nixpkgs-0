From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] python3Packages.py-nymta: 0.4.0 -> 0.4.1
Date: Fri, 14 Aug 2026 19:53:16 +0000
Message-ID: <552745.patch.7f7b6b74da28@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/7f7b6b74da28609d416edd238d4493594c1c7a68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OnFreund/py-nymta/compare/0.4.0...0.4.1

Changelog: https://github.com/OnFreund/py-nymta/releases/tag/0.4.1
---
 pkgs/development/python-modules/py-nymta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-nymta/default.nix b/pkgs/development/python-modules/py-nymta/default.nix
index add160580ec8..147c4ab45ba3 100644
--- a/pkgs/development/python-modules/py-nymta/default.nix
+++ b/pkgs/development/python-modules/py-nymta/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-nymta";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OnFreund";
     repo = "py-nymta";
     tag = finalAttrs.version;
-    hash = "sha256-JVcdpS7qcrULOLnlV2ZJr7NQPJGGUKfrQCFcb64X2ak=";
+    hash = "sha256-K7GJ8UsUjgdlzQ0AWhVN3dIJMWpRy82L2kp0m03A+tE=";
   };
 
   build-system = [ setuptools ];
