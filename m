From: "qr243vbi" <qr243vbi@atomicmail.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update package.nix
Date: Thu, 02 Apr 2026 02:54:01 +0000
Message-ID: <505890.patch.d044c6ae26a3@nixpkgs.nixlore.dev>
In-Reply-To: <505890@nixpkgs.nixlore.dev>
References: <505890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505890/commits/d044c6ae26a3712f20487be743b34e590addd7d5
X-GitHub-Login: qr243vbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekobox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nekobox/package.nix b/pkgs/by-name/ne/nekobox/package.nix
index 3d22c31b7538..0ed9a3f0b76f 100644
--- a/pkgs/by-name/ne/nekobox/package.nix
+++ b/pkgs/by-name/ne/nekobox/package.nix
@@ -61,7 +61,7 @@ pkgs.stdenv.mkDerivation rec {
     description = "NyameBox, The Original NekoBox Rebranded, the cross-platform Qt proxy utility, empowered by sing-box and thrift";
     homepage = "https://github.com/qr243vbi/nekobox";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ qr243vbi ];
+    maintainers = with maintainers; [ "qr243vbi" ];
     mainProgram = "nekobox";
     platforms = lib.platforms.linux;
   };
