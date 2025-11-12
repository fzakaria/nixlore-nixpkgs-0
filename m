From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkg: 0.6.1 -> 0.7.1
Date: Wed, 12 Nov 2025 14:38:20 +0000
Message-ID: <460949.patch.3827f1eff39e@nixpkgs.nixlore.dev>
In-Reply-To: <460949@nixpkgs.nixlore.dev>
References: <460949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460949/commits/3827f1eff39e91fea214990d0ae2056e10e43b62
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.nic.cz/packaging/apkg/-/blob/v0.7.1/docs/news.md
---
 pkgs/by-name/ap/apkg/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apkg/package.nix b/pkgs/by-name/ap/apkg/package.nix
index c1a182bd2746..73866d43c3b8 100644
--- a/pkgs/by-name/ap/apkg/package.nix
+++ b/pkgs/by-name/ap/apkg/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "apkg";
-  version = "0.6.1";
+  version = "0.7.1";
   format = "pyproject";
 
   src = fetchFromGitLab {
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
     owner = "packaging";
     repo = "apkg";
     tag = "v${version}";
-    hash = "sha256-rFcHgNaZBTKO0tU7O8fz2eOD731sLHWxhh0x5mMo9uw=";
+    hash = "sha256-YiuJVwwLnka2KUh0xNPkcBuMSQHMyMzgoipiDzZvDI4=";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -31,8 +31,9 @@ python3Packages.buildPythonApplication rec {
     distro # current distro detection
     jinja2 # templating
     packaging # version parsing
+    pyyaml # YAML for serialization
     requests # HTTP for humans™
-    toml # config files
+    toml # TOML for config files
   ];
 
   nativeBuildInputs = with python3Packages; [
