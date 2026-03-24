From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.aiotedee: 0.2.25 -> 0.2.27
Date: Tue, 24 Mar 2026 19:40:46 +0000
Message-ID: <503130.patch.bbb182d06da8@nixpkgs.nixlore.dev>
In-Reply-To: <503130@nixpkgs.nixlore.dev>
References: <503130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503130/commits/bbb182d06da85332db1212a7cb3f7be3cae454ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/aiotedee/compare/v0.2.25...v0.2.27

Changelog: https://github.com/zweckj/aiotedee/releases/tag/v0.2.27
---
 pkgs/development/python-modules/aiotedee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotedee/default.nix b/pkgs/development/python-modules/aiotedee/default.nix
index 7499922ce215..51e9fa355e31 100644
--- a/pkgs/development/python-modules/aiotedee/default.nix
+++ b/pkgs/development/python-modules/aiotedee/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiotedee";
-  version = "0.2.25";
+  version = "0.2.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "aiotedee";
     tag = "v${version}";
-    hash = "sha256-xVZrXKJXQd+Jklka+LGA/q+vgQqsVH+prboM6G3CWWg=";
+    hash = "sha256-yN5v/kZ3oX3HYqgQR33gyCkGkHaAdPpP1Q9Q0eavJJs=";
   };
 
   build-system = [ setuptools ];
