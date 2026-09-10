From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] comfyui: 0.34.1 -> 0.35.0
Date: Thu, 10 Sep 2026 15:12:28 +0000
Message-ID: <561942.patch.8e348f9f672e@nixpkgs.nixlore.dev>
In-Reply-To: <561942@nixpkgs.nixlore.dev>
References: <561942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561942/commits/8e348f9f672e707837d58a0cb4484a0df3bb49e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/ComfyUI/compare/v0.34.1...v0.35.0

Changelog: https://github.com/Comfy-Org/ComfyUI/releases/tag/v0.35.0
---
 pkgs/by-name/co/comfyui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 612513421f34..90de37186be1 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -74,7 +74,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "comfyui";
-  version = "0.34.1";
+  version = "0.35.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -83,7 +83,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "Comfy-Org";
     repo = "ComfyUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ep0ghTptdzn82a5Mwwgzu4Ka7v7PrNBb3pAWqrykdcM=";
+    hash = "sha256-ffT9euBDsxpmq4wzd9R2QUcCgI/YnfQOsvC5HuAekUM=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
