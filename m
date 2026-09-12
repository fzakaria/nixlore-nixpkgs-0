From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.configargparse: 1.7.5 -> 1.7.7
Date: Sat, 12 Sep 2026 02:09:10 +0000
Message-ID: <562450.patch.148d79c7cde4@nixpkgs.nixlore.dev>
In-Reply-To: <562450@nixpkgs.nixlore.dev>
References: <562450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562450/commits/148d79c7cde49b541e605d51fd3c24f9d25feb27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configargparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
index d6cba9cb5b45..602c7e85f338 100644
--- a/pkgs/development/python-modules/configargparse/default.nix
+++ b/pkgs/development/python-modules/configargparse/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "configargparse";
-  version = "1.7.5";
+  version = "1.7.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bw2";
     repo = "ConfigArgParse";
     tag = "v${version}";
-    hash = "sha256-ZRdwA3X1TCv0BIwr1gFeSi6UuziXiazciKw/6ewkpRE=";
+    hash = "sha256-s1QkHTU36Kj+XK8dNiEXAxZrW2oDPISai056V+B4eog=";
   };
 
   build-system = [
