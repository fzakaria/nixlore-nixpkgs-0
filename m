From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ydata-profiling: 4.18.0 -> 4.18.1
Date: Sun, 01 Feb 2026 21:33:50 +0000
Message-ID: <486042.patch.8344a1fab71c@nixpkgs.nixlore.dev>
In-Reply-To: <486042@nixpkgs.nixlore.dev>
References: <486042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486042/commits/8344a1fab71cd847aa030461d0c068068357af87
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ydataai/ydata-profiling/compare/v4.18.0...v4.18.1

Changelog: https://github.com/ydataai/ydata-profiling/releases/tag/v4.18.1
---
 pkgs/development/python-modules/ydata-profiling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 8df85d97257e..7f3a564c81c0 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "ydata-profiling";
-  version = "4.18.0";
+  version = "4.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ydataai";
     repo = "ydata-profiling";
     tag = "v${version}";
-    hash = "sha256-fzHKIojgFlyYH27z0NwCkf0nIkoIyGj5IoKIdy82Da4=";
+    hash = "sha256-CNeHsOpFkKvcCWGEholabcsqXJzINUUxFZ7I5bPBoYM=";
   };
 
   postPatch = ''
