From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-input-libinput: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 03:48:54 +0000
Message-ID: <530209.patch.25c6fef52b44@nixpkgs.nixlore.dev>
In-Reply-To: <530209@nixpkgs.nixlore.dev>
References: <530209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530209/commits/25c6fef52b4460c2a3bd8dc1647f19d2a749cf0b
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-input-libinput/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xf86-input-libinput/package.nix b/pkgs/by-name/xf/xf86-input-libinput/package.nix
index f3852ab9ad9a..59b23d76cc83 100644
--- a/pkgs/by-name/xf/xf86-input-libinput/package.nix
+++ b/pkgs/by-name/xf/xf86-input-libinput/package.nix
@@ -60,7 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://gitlab.freedesktop.org/xorg/driver/xf86-input-libinput";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     pkgConfigModules = [ "xorg-libinput" ];
     platforms = lib.platforms.unix;
   };
