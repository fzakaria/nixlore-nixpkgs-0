From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.youtubeaio: 2.1.1 -> 2.1.2
Date: Sun, 29 Mar 2026 17:31:15 +0000
Message-ID: <504760.patch.b17eb6625f78@nixpkgs.nixlore.dev>
In-Reply-To: <504760@nixpkgs.nixlore.dev>
References: <504760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504760/commits/b17eb6625f78da7a7dfe6c388471edf112c61717
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-youtube/compare/v2.1.1...v2.1.2

Changelog: https://github.com/joostlek/python-youtube/releases/tag/v2.1.2
---
 pkgs/development/python-modules/youtubeaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/youtubeaio/default.nix b/pkgs/development/python-modules/youtubeaio/default.nix
index b97727cc91e3..ddb4a6edb589 100644
--- a/pkgs/development/python-modules/youtubeaio/default.nix
+++ b/pkgs/development/python-modules/youtubeaio/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "youtubeaio";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-youtube";
     tag = "v${version}";
-    hash = "sha256-2PqVFZ5816g8Ilc0Mhlm+Gzw/eOSaC1JYPY/t2yzxCU=";
+    hash = "sha256-GE06T3NSA2JdPSd2kS7rf3abI+b/zegS34n3Oxj2tnE=";
   };
 
   build-system = [ poetry-core ];
