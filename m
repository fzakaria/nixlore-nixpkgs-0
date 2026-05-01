From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonschema-path: 0.4.5 -> 0.4.6
Date: Fri, 01 May 2026 16:03:27 +0000
Message-ID: <515522.patch.b77f8c634b8d@nixpkgs.nixlore.dev>
In-Reply-To: <515522@nixpkgs.nixlore.dev>
References: <515522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515522/commits/b77f8c634b8df9184dbadaf18387e5bfcc30c0cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/jsonschema-path/compare/0.4.5...0.4.6

Changelog: https://github.com/p1c2u/jsonschema-path/releases/tag/0.4.6
---
 pkgs/development/python-modules/jsonschema-path/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-path/default.nix b/pkgs/development/python-modules/jsonschema-path/default.nix
index b6be7d4e5171..85cdc1f45b59 100644
--- a/pkgs/development/python-modules/jsonschema-path/default.nix
+++ b/pkgs/development/python-modules/jsonschema-path/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "jsonschema-path";
-  version = "0.4.5";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = "jsonschema-path";
     tag = version;
-    hash = "sha256-xDNWQddw4ftq762EPvTjyXUEsyRfgs2ffeKVgbWVUs4=";
+    hash = "sha256-abAhWtBnZUeg1VGphfnvxPzSnPM6VjM/XKLPJVIrIXg=";
   };
 
   build-system = [ poetry-core ];
