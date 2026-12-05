From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyatmo: 9.9.1 -> 9.9.4
Date: Sat, 05 Dec 2026 16:23:23 +0000
Message-ID: <597999.patch.5bdd3e1deecd@nixpkgs.nixlore.dev>
In-Reply-To: <597999@nixpkgs.nixlore.dev>
References: <597999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597999/commits/5bdd3e1deecd6cd8fca5c0b2fa81dddb58309db7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatmo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyatmo/default.nix b/pkgs/development/python-modules/pyatmo/default.nix
index c12b052016da..c2bbdb7ee5d0 100644
--- a/pkgs/development/python-modules/pyatmo/default.nix
+++ b/pkgs/development/python-modules/pyatmo/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pyatmo";
-  version = "9.9.1";
+  version = "9.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jabesq-org";
     repo = "pyatmo";
     tag = "v${version}";
-    hash = "sha256-TJHCBGO9Pi3elewj4C9kIf4J9pyhSO5bYGONA3onvRE=";
+    hash = "sha256-IX6SNfnFVMQEt2VpyXrMjOX06sWeE9cTBd4rDx4OWq8=";
   };
 
   pythonRelaxDeps = [
