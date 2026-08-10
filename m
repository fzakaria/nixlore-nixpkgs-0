From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-iaas: 1.5.0 -> 1.6.0
Date: Mon, 10 Aug 2026 17:21:37 +0000
Message-ID: <551200.patch.d96149614552@nixpkgs.nixlore.dev>
In-Reply-To: <551200@nixpkgs.nixlore.dev>
References: <551200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551200/commits/d9614961455247e2a4625dd91bc1a01c5f612c80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-iaas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-iaas/default.nix b/pkgs/development/python-modules/stackit-iaas/default.nix
index 19276fc23c73..f1d21669c0e1 100644
--- a/pkgs/development/python-modules/stackit-iaas/default.nix
+++ b/pkgs/development/python-modules/stackit-iaas/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-iaas";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_iaas";
     inherit (finalAttrs) version;
-    hash = "sha256-ImLGPbL7C9cHI3ia9vM+u/1nGhRmKGujSeLn7979byI=";
+    hash = "sha256-E3qmdQnVagEGHwKJYt1ViAWp4SO81a6tc4qXiqE0uXU=";
   };
 
   build-system = [ hatchling ];
