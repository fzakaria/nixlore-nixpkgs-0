From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ecwolf: Update meta.description
Date: Fri, 24 Apr 2026 22:59:11 +0000
Message-ID: <513217.patch.ce324852cb12@nixpkgs.nixlore.dev>
In-Reply-To: <513217@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217/commits/ce324852cb123f7f16ded1ef610f4c55d4da1711
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change makes ecwolf.meta.description one of the ECWolf project’s
official descriptions more closely. The official description was taken
from the first sentence of this page [1] and tweaked to follow Nixpkgs’s
rules for meta.description values [2].

[1]: <https://maniacsvault.net/ecwolf>
[2]: pkgs/README.md
---
 pkgs/by-name/ec/ecwolf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index 35c8da61602a..ee0f4b64ea1b 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   meta = {
-    description = "Enhanched SDL-based port of Wolfenstein 3D for various platforms";
+    description = "Advanced source port for Wolfenstein 3D, Spear of Destiny, and Super 3D Noah's Ark";
     mainProgram = "ecwolf";
     homepage = "https://maniacsvault.net/ecwolf/";
     license = lib.licenses.gpl2Plus;
