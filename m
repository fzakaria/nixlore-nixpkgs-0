From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lprint: 1.3.1 -> 1.4.0
Date: Mon, 08 Jun 2026 23:58:10 +0000
Message-ID: <529705.patch.0730ae3df74e@nixpkgs.nixlore.dev>
In-Reply-To: <529705@nixpkgs.nixlore.dev>
References: <529705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529705/commits/0730ae3df74ee5791e495e82008377e8daaf865d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efb85db5be6d9dd8bbd13bf68cb57eebec44ce35)
---
 pkgs/by-name/lp/lprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lp/lprint/package.nix b/pkgs/by-name/lp/lprint/package.nix
index b3cff9d725c4..1cfc3cd8898d 100644
--- a/pkgs/by-name/lp/lprint/package.nix
+++ b/pkgs/by-name/lp/lprint/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lprint";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "lprint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1OOLGQ8S4oRNSJanX/AzJ+g5F+jYnE/+o+ie5ucY22U=";
+    hash = "sha256-r5mOwkU828btDdt0y7JrEl6KSim8VaF/y4R58zPX3eI=";
   };
 
   outputs = [
