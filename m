From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] fwts: add mBornand as one of the maintainers
Date: Sun, 06 Dec 2026 17:28:20 +0000
Message-ID: <598381.patch.0200c8edb443@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/0200c8edb44311eba00cc3414fc98ee2650bdbb8
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwts/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fw/fwts/package.nix b/pkgs/by-name/fw/fwts/package.nix
index c1a893b72b24..b43172691af1 100644
--- a/pkgs/by-name/fw/fwts/package.nix
+++ b/pkgs/by-name/fw/fwts/package.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Firmware Test Suite";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ tadfisher ];
+    maintainers = with lib.maintainers; [
+      mBornand
+      tadfisher
+    ];
   };
 })
