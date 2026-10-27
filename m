From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailor-gui: remove xaverdh from maintainers
Date: Tue, 27 Oct 2026 06:27:37 +0000
Message-ID: <579555.patch.705e61d83ad5@nixpkgs.nixlore.dev>
In-Reply-To: <579555@nixpkgs.nixlore.dev>
References: <579555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579555/commits/705e61d83ad5e980b02fa11b5f4a99496dce904a
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailor-gui/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailor-gui/package.nix b/pkgs/by-name/ta/tailor-gui/package.nix
index f4cb6a9089d2..3f86421d9d4c 100644
--- a/pkgs/by-name/ta/tailor-gui/package.nix
+++ b/pkgs/by-name/ta/tailor-gui/package.nix
@@ -65,9 +65,7 @@ stdenv.mkDerivation {
     '';
     homepage = "https://github.com/AaronErhardt/tuxedo-rs";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      xaverdh
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
