From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlite-core: 0.8.7 -> 0.8.8
Date: Fri, 04 Dec 2026 14:52:55 +0000
Message-ID: <597528.patch.d3c668dbf2e4@nixpkgs.nixlore.dev>
In-Reply-To: <597528@nixpkgs.nixlore.dev>
References: <597528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597528/commits/d3c668dbf2e43aa1a872aa341b788c5c26438f7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6afe547f9e5a4ddf493f802cb19e16e855d6990)
---
 pkgs/development/python-modules/jupyterlite-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index b9ed53f74aac..a7522a48394c 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlite-core";
-  version = "0.8.7";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlite";
     repo = "jupyterlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NhEASYiPdu/lkBUCiH4nVI6iEBb9v3Djs/9N+BovfgA=";
+    hash = "sha256-5V4JtPBehL8op3SLdY1wVDaOzaAgBzo1RDu6BvKvwVE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/jupyterlite-core";
