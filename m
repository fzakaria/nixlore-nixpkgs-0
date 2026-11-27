From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usb-modeswitch-data: 20251207 -> 20261111
Date: Fri, 27 Nov 2026 00:42:57 +0000
Message-ID: <593925.patch.89336a986b43@nixpkgs.nixlore.dev>
In-Reply-To: <593925@nixpkgs.nixlore.dev>
References: <593925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593925/commits/89336a986b4370d7fe06d5613a7ede5540dfdadc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usb-modeswitch-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usb-modeswitch-data/package.nix b/pkgs/by-name/us/usb-modeswitch-data/package.nix
index 348ff4fa7fee..fbeb1eb022fc 100644
--- a/pkgs/by-name/us/usb-modeswitch-data/package.nix
+++ b/pkgs/by-name/us/usb-modeswitch-data/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "usb-modeswitch-data";
-  version = "20251207";
+  version = "20261111";
 
   src = fetchurl {
     url = "https://www.draisberghof.de/usb_modeswitch/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-C7EtZK7l5GfDGvYaU/uCj/eqWcVKgsqF7u3kxWkL+mY=";
+    hash = "sha256-IhUHV02n0R3r26lOQM8WS1n7ixm+Gj7L7HbjSLek+nM=";
   };
 
   doInstallCheck = true;
