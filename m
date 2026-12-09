From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] argocd: 3.6.3 -> 3.6.4
Date: Wed, 09 Dec 2026 16:42:28 +0000
Message-ID: <599916.patch.94a7df0611cb@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/94a7df0611cb9e0f22c9862a0c827770104ada01
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index b75dc81e09f3..0f7ed2f04b79 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.6.3";
+  version = "3.6.4";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8N9iPNhZLc+q7m9R6avl3YSP5eWJ9qy6K1OzYG5lZ5I=";
+    hash = "sha256-j2eNHQ0QPWudY7yEqFIZltJuGwSA7JQyVVkFosLRyGM=";
   };
 
   ui = stdenv.mkDerivation (uiAttrs: {
