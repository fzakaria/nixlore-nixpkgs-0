From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svgpathtools: 1.7.4 -> 1.8.0
Date: Fri, 11 Sep 2026 11:26:44 +0000
Message-ID: <562250.patch.806da56e54fa@nixpkgs.nixlore.dev>
In-Reply-To: <562250@nixpkgs.nixlore.dev>
References: <562250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562250/commits/806da56e54fa567bc28a0df4fd11dbb7c59208ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgpathtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svgpathtools/default.nix b/pkgs/development/python-modules/svgpathtools/default.nix
index 8eb21500a61a..790d8983cf9c 100644
--- a/pkgs/development/python-modules/svgpathtools/default.nix
+++ b/pkgs/development/python-modules/svgpathtools/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "svgpathtools";
-  version = "1.7.4";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mathandy";
     repo = "svgpathtools";
     tag = "v${version}";
-    hash = "sha256-kuVEP4iVwFIiSON1CxbsmExu2ioKEhQXDeEpqULI0Rk=";
+    hash = "sha256-m+sjXVSF1gUksbq09DQvazn3IxadX9YJXqw3kTRO7Ac=";
   };
 
   build-system = [
