From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-core: 5.0.2 -> 5.1.0
Date: Fri, 10 Jul 2026 15:37:51 +0000
Message-ID: <540412.patch.c0c394020772@nixpkgs.nixlore.dev>
In-Reply-To: <540412@nixpkgs.nixlore.dev>
References: <540412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540412/commits/c0c39402077238dcaa3250648b7b74fc80f5ed8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 2e7b6113fb0d..5a07173c6815 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-core";
-  version = "5.0.2";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0k+erTXt/GyJXQN+v5qzlNg+BUl1185MLOZ6U8ySi7U=";
+    hash = "sha256-HcfP6Lpg1ZqDITf6V1JUtBNauyus7yv9rcBD+xgmNO4=";
   };
 
   build-system = [
