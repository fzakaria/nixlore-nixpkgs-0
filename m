From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rchitect: 0.4.10 -> 0.5.2
Date: Thu, 08 Oct 2026 22:36:19 +0000
Message-ID: <571906.patch.55be38921e64@nixpkgs.nixlore.dev>
In-Reply-To: <571906@nixpkgs.nixlore.dev>
References: <571906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571906/commits/55be38921e64178b81bd7d5bdcb1a6d99b2773fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rchitect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index 1dd16968b254..d22dae7f5e9b 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "rchitect";
-  version = "0.4.10";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "rchitect";
     tag = "v${version}";
-    hash = "sha256-CTXvca687RL1aFxf7jptcNIKPUcugzFdVTSyApcaWS4=";
+    hash = "sha256-/p77OoEJWc7aME7itWkwZAHJW7sNEB1iAUwvbCis//U=";
   };
 
   postPatch = ''
