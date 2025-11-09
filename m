From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] weblate: 5.14 -> 5.14.3
Date: Sun, 09 Nov 2025 07:54:32 +0000
Message-ID: <459995.patch.3137ea162853@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/3137ea162853059f50baa75a8e1994fe6473f885
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/WeblateOrg/weblate/compare/weblate-5.14...weblate-5.14.3

Changelog:
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.14.3
---
 pkgs/by-name/we/weblate/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 8a34ea867162..10f23f721c9b 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -22,7 +22,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.14";
+  version = "5.14.3";
 
   pyproject = true;
 
@@ -35,7 +35,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-XIaVM9bsgv6qJ1Q/6wzfO7D04WsUEkxNnJlyLd5+bY4=";
+    hash = "sha256-DwoJ24yGLJt+bItN/9SW0ruf+Lz3A9JxvD4QjlKaqzw=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
@@ -176,5 +176,6 @@ python.pkgs.buildPythonApplication rec {
     ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ erictapen ];
+    mainProgram = "weblate";
   };
 }
