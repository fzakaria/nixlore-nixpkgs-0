From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orion-browser: 149 -> 151
Date: Thu, 20 Aug 2026 05:36:52 +0000
Message-ID: <554601.patch.218e19987602@nixpkgs.nixlore.dev>
In-Reply-To: <554601@nixpkgs.nixlore.dev>
References: <554601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554601/commits/218e1998760221f551df5da730cc862ccaf7a7c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orion-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orion-browser/package.nix b/pkgs/by-name/or/orion-browser/package.nix
index 280e11396949..0a6bf469d4c4 100644
--- a/pkgs/by-name/or/orion-browser/package.nix
+++ b/pkgs/by-name/or/orion-browser/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "orion-browser";
-  version = "149";
+  version = "151";
 
   src = fetchurl {
     url = "https://cdn.kagi.com/updates/26_0/${finalAttrs.version}.zip";
-    hash = "sha256-C0mtGNE9Or0alFe2Gu4LkRcHMvk1RLXZ/mUo/XtWB2g=";
+    hash = "sha256-d6Va5mwN+ulAaFbo4dIKENzQammRdfkFnqOV2zmPgQA=";
   };
 
   strictDeps = true;
