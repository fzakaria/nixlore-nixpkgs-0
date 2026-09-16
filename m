From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: 2.26.31.27 -> 2.26.37.15
Date: Wed, 16 Sep 2026 08:25:45 +0000
Message-ID: <563814.patch.4d859bae528d@nixpkgs.nixlore.dev>
In-Reply-To: <563814@nixpkgs.nixlore.dev>
References: <563814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563814/commits/4d859bae528da4e0f0d468781276ac11341df855
X-GitHub-Login: AiroPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index 9e59bd17f557..e0f1be793ab0 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.26.31.27";
+  version = "2.26.37.15";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
     url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
-    hash = "sha256-bB4RVqk+v5QdsOvgTc4hA6EF/s1KIBnrL+HXwsm89/c=";
+    hash = "sha256-JpUJ7R0Ah7oEEBMQvnjfPGkFQuzuIt3gtbWNYNqcldY=";
   };
 
   dontConfigure = true;
