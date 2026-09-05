From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fsv: fix license
Date: Sat, 05 Sep 2026 01:59:42 +0000
Message-ID: <560078.patch.72d6471250b2@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078/commits/72d6471250b2ba372fb8bc2bc1e9af3de8280b97
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsv/package.nix b/pkgs/by-name/fs/fsv/package.nix
index 5d3867bf044c..2c242a21da7f 100644
--- a/pkgs/by-name/fs/fsv/package.nix
+++ b/pkgs/by-name/fs/fsv/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
       by the host computer's memory and graphics hardware.
     '';
     homepage = "https://github.com/jabl/fsv";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ rnhmjoj ];
     mainProgram = "fsv";
