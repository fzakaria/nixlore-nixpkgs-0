From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epeg: replace license with mit-enna
Date: Mon, 03 Nov 2025 20:47:16 +0000
Message-ID: <458238.patch.77b44c97c989@nixpkgs.nixlore.dev>
In-Reply-To: <458238@nixpkgs.nixlore.dev>
References: <458238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458238/commits/77b44c97c989f59f78328910eb6b234cc85825a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full match according to https://tools.spdx.org/app/check_license/
---
 pkgs/by-name/ep/epeg/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epeg/package.nix b/pkgs/by-name/ep/epeg/package.nix
index 6f02069ab731..0fb3be941948 100644
--- a/pkgs/by-name/ep/epeg/package.nix
+++ b/pkgs/by-name/ep/epeg/package.nix
@@ -43,9 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mattes/epeg";
     description = "Insanely fast JPEG/ JPG thumbnail scaling";
     platforms = platforms.linux ++ platforms.darwin;
-    license = {
-      url = "https://github.com/mattes/epeg#license";
-    };
+    license = lib.licenses.mit-enna;
     maintainers = with maintainers; [ nh2 ];
     mainProgram = "epeg";
   };
