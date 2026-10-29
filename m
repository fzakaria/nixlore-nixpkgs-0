From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlab: 4.6.4 -> 4.6.5
Date: Thu, 29 Oct 2026 21:44:21 +0000
Message-ID: <580696.patch.ba5b387d9ed9@nixpkgs.nixlore.dev>
In-Reply-To: <580696@nixpkgs.nixlore.dev>
References: <580696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580696/commits/ba5b387d9ed9127a3349cda881d6f153d0300b01
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlab/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index caee4848e780..4382a1084e91 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -38,7 +38,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlab";
-  version = "4.6.4";
+  version = "4.6.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterlab";
     repo = "jupyterlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UEyqx8xibK2Ll1zqWJBoilAvvjypF6zuSR2ywXXseqE=";
+    hash = "sha256-g291fLsvch4JDGWNLLj0DfsZuz7cuq6tGJal1Ir35lQ=";
   };
 
   nativeBuildInputs = [
@@ -68,7 +68,7 @@ buildPythonPackage (finalAttrs: {
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
     sourceRoot = "${finalAttrs.src.name}/jupyterlab/staging";
-    hash = "sha256-aGQkcZmNYS1plaZReN9oLMVwbDO6/zyQX/NUSGFzg+4=";
+    hash = "sha256-ruWPFswCEx9yDJgu19Ayy+pWlJz10s6PfxqVXJVEe/g=";
   };
 
   preBuild = ''
