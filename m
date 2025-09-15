From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.ydata-profiling: 4.18.0 -> 4.18.1
Date: Mon, 15 Sep 2025 03:52:19 +0000
Message-ID: <443053.patch.a995facd3bb5@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/a995facd3bb5e67139d48a8d7d1d4120751f4d8c
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ydataai/ydata-profiling/releases/tag/v4.18.1

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/ydata-profiling/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 8df85d97257e..216f6994a26a 100644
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
@@ -119,7 +119,7 @@ buildPythonPackage rec {
   meta = {
     description = "Create HTML profiling reports from Pandas DataFrames";
     homepage = "https://ydata-profiling.ydata.ai";
-    changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/v${version}";
+    changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "ydata_profiling";
