From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strichliste: 2.1.0 -> 2.1.2
Date: Thu, 23 Jul 2026 09:18:07 +0000
Message-ID: <544817.patch.95aea2726d74@nixpkgs.nixlore.dev>
In-Reply-To: <544817@nixpkgs.nixlore.dev>
References: <544817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544817/commits/95aea2726d74471ad19c3d41402b053107e0b65f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strichliste/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/strichliste/package.nix b/pkgs/by-name/st/strichliste/package.nix
index 03ce5c895245..65f40762bb24 100644
--- a/pkgs/by-name/st/strichliste/package.nix
+++ b/pkgs/by-name/st/strichliste/package.nix
@@ -9,16 +9,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "strichliste-backend";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "strichliste";
     repo = "strichliste-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ps0IJBXVchPaW2Tx4rfD02EFYiv3oTyaNB6/V7txeM0=";
+    hash = "sha256-ocaawrzvBelwNzefhEntdr5YFWTnnaTiXnFsMQRucmI=";
   };
 
-  vendorHash = "sha256-PLq+XiZIJyyzVq+87timGO/jbPB4ZYQqSZilZMIE4Cw=";
+  vendorHash = "sha256-FC3g8ty6eVlO4SjV28+YEI3IWIXWs8XzOdOUtTRTJJw=";
   composerNoDev = true;
   composerNoPlugins = false;
   composerStrictValidation = true;
