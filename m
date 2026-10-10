From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-collaboration: 5.0.2 -> 5.0.4
Date: Sat, 10 Oct 2026 02:53:15 +0000
Message-ID: <572328.patch.951fc7faa6a4@nixpkgs.nixlore.dev>
In-Reply-To: <572328@nixpkgs.nixlore.dev>
References: <572328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572328/commits/951fc7faa6a4653779f74aa6a27de66c0701797b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-collaboration/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index f00a742a766b..6357b3a67e3e 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-collaboration";
-  version = "5.0.2";
+  version = "5.0.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterlab";
     repo = "jupyter-collaboration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cGCM4kkBwOaXcGWuihOglLsjTKpTrejhwzYVE1g9jBI=";
+    hash = "sha256-RsMYPaozu4WEhQq9m6afqsXWxrwfaMDe87tly2d4cMo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/projects/jupyter-collaboration";
