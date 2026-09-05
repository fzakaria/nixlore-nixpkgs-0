From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] eggdbus: fix license
Date: Sat, 05 Sep 2026 01:59:39 +0000
Message-ID: <560078.patch.7631f13d8817@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078/commits/7631f13d88171b736792987e3c1be1d8e2fcdcc1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eggdbus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eg/eggdbus/package.nix b/pkgs/by-name/eg/eggdbus/package.nix
index 58230739554a..579f9b340ecd 100644
--- a/pkgs/by-name/eg/eggdbus/package.nix
+++ b/pkgs/by-name/eg/eggdbus/package.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://hal.freedesktop.org/releases/";
     description = "D-Bus bindings for GObject";
     platforms = lib.platforms.linux;
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl2Plus;
   };
 })
