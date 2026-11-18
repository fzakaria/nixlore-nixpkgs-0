From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.configargparse: 1.9.0 -> 1.10.2
Date: Wed, 18 Nov 2026 06:51:29 +0000
Message-ID: <589775.patch.5526811b89f0@nixpkgs.nixlore.dev>
In-Reply-To: <589775@nixpkgs.nixlore.dev>
References: <589775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589775/commits/5526811b89f0e3a9b4b466e4b506c25be4b5ce74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configargparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
index 1309beadd533..1e351d6f9ffe 100644
--- a/pkgs/development/python-modules/configargparse/default.nix
+++ b/pkgs/development/python-modules/configargparse/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "configargparse";
-  version = "1.9.0";
+  version = "1.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bw2";
     repo = "ConfigArgParse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ehzjwHLcxRw3O/g77lGG4tKWCc4ppswq+vcm0QCYFo=";
+    hash = "sha256-am2t/0FaHyc7Myi7lC8vnkZWRHGRVVEnp0aZ8EqHt88=";
   };
 
   build-system = [
