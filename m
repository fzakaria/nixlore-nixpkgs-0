From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.sendspin: 7.6.0 -> 8.0.0
Date: Wed, 21 Oct 2026 20:41:08 +0000
Message-ID: <576995.patch.1ede68db2e18@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995/commits/1ede68db2e1845185355bf8bfe11ec71b35e1cf0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/sendspin-cli/compare/7.6.0...8.0.0

Changelog: https://github.com/Sendspin/sendspin-cli/releases/tag/8.0.0
---
 pkgs/development/python-modules/sendspin/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index 3e5bd1c9470c..79a3caaaa530 100644
--- a/pkgs/development/python-modules/sendspin/default.nix
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -21,16 +21,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sendspin";
-  version = "7.6.0";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "sendspin-cli";
     tag = finalAttrs.version;
-    hash = "sha256-unNlx0A5Jh3mkPp4G86DY41UExA5IEwMM8E0/jfaBkY=";
+    hash = "sha256-88mKR0hmVMVLLl1GTVZYEAQg3b/DUOG30kHlyXQ2kLE=";
   };
 
+  pythonRelaxDeps = [ "aiosendspin" ];
+
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
