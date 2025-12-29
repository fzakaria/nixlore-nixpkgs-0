From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.py-melissa-climate: 3.0.2 -> 3.0.3
Date: Mon, 29 Dec 2025 22:48:27 +0000
Message-ID: <475170.patch.0d2ab9c4267c@nixpkgs.nixlore.dev>
In-Reply-To: <475170@nixpkgs.nixlore.dev>
References: <475170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475170/commits/0d2ab9c4267c910132efebbc97d695ea3b93039c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kennedyshead/py-melissa-climate/compare/v3.0.2...V3.0.3

Changelog: https://github.com/kennedyshead/py-melissa-climate/releases/tag/V3.0.3
---
 .../python-modules/py-melissa-climate/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-melissa-climate/default.nix b/pkgs/development/python-modules/py-melissa-climate/default.nix
index f1167d2b04a4..b59562421f63 100644
--- a/pkgs/development/python-modules/py-melissa-climate/default.nix
+++ b/pkgs/development/python-modules/py-melissa-climate/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "py-melissa-climate";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kennedyshead";
     repo = "py-melissa-climate";
-    tag = "v${version}";
-    hash = "sha256-VSKSa7K2fF6NMLN39HzkqK7/9vGHmmmPFw6mIiJNZ84=";
+    tag = "V${version}";
+    hash = "sha256-vKnIFrviCJLMqYUdKKJtqOmD1ZtgtMBMLApG+YiqZdY=";
   };
 
   build-system = [ setuptools ];
