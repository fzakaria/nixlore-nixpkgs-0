From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compare50: 1.2.7 -> 1.2.13
Date: Fri, 01 Aug 2025 12:03:12 +0000
Message-ID: <430099.patch.518cb6ff8c31@nixpkgs.nixlore.dev>
In-Reply-To: <430099@nixpkgs.nixlore.dev>
References: <430099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430099/commits/518cb6ff8c31b3d794cbc01ed04001872ef2979d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compare50/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/compare50/package.nix b/pkgs/by-name/co/compare50/package.nix
index 0981bb9454b7..e1fa66017524 100644
--- a/pkgs/by-name/co/compare50/package.nix
+++ b/pkgs/by-name/co/compare50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "compare50";
-  version = "1.2.7";
+  version = "1.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "compare50";
     tag = "v${version}";
-    hash = "sha256-T7ts/9Uux2gVhh5EGv8PRh9cbCQDbLBYD06sWqNSvLU=";
+    hash = "sha256-qRESVE9242Leo6js+YrRrLff7C3IjWFKSN2/GsC/8VA=";
   };
 
   postPatch = ''
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication rec {
     description = "Tool for detecting similarity in code supporting over 300 languages";
     homepage = "https://cs50.readthedocs.io/projects/compare50/en/latest/";
     downloadPage = "https://github.com/cs50/compare50";
-    changelog = "https://github.com/cs50/compare50/releases/tag/v${version}";
+    changelog = "https://github.com/cs50/compare50/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
