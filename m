From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-builder: 1.2.2 -> 1.2.3
Date: Sun, 11 Oct 2026 16:58:36 +0000
Message-ID: <572886.patch.6ca1eb8f4a16@nixpkgs.nixlore.dev>
In-Reply-To: <572886@nixpkgs.nixlore.dev>
References: <572886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572886/commits/6ca1eb8f4a16baf0b03243ab3130e0dfcaa17201
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-builder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-builder/default.nix b/pkgs/development/python-modules/jupyter-builder/default.nix
index 9937acede927..82877061d0b4 100644
--- a/pkgs/development/python-modules/jupyter-builder/default.nix
+++ b/pkgs/development/python-modules/jupyter-builder/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-builder";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterlab";
     repo = "jupyter-builder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G6Do2g/WNULgLQo18v9FgVIbug4ls/KXNrMl8+gvD9s=";
+    hash = "sha256-FUCK2tKzL4sj5kld+Z/b/82RSRbyZjGNAqlwST9XH1w=";
   };
 
   build-system = [
