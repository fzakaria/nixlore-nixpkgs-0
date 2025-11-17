From: "Simon Hilchenbach" <simon@hilchenba.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatsapp-for-mac: 2.25.22.79 -> 2.25.34.17
Date: Mon, 17 Nov 2025 18:10:36 +0000
Message-ID: <462640.patch.f2d4d05e0cc7@nixpkgs.nixlore.dev>
In-Reply-To: <462640@nixpkgs.nixlore.dev>
References: <462640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462640/commits/f2d4d05e0cc734ccfac4f820d51346d74a4acf2f
X-GitHub-Login: shilch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index ee1c9a957e52..acf1e1436586 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.25.22.79";
+  version = "2.25.34.17";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master&is_buck=true";
-    hash = "sha256-LYjPMiXLD1U5ZNt/acBagrV2RS7U/OGMJ06mUFBluSQ=";
+    hash = "sha256-tPXrzSZrjAb0gO3N4Hjpyb7LQqMbBIZKhzugxBtVjXY=";
   };
 
   dontConfigure = true;
