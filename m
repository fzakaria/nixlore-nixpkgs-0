From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] utsushi-networkscan: fix homepage
Date: Sun, 20 Sep 2026 03:08:58 +0000
Message-ID: <565116.patch.98e4fa660468@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/98e4fa660468a60835ae4fb3a9f36e4cf9458569
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utsushi-networkscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ut/utsushi-networkscan/package.nix b/pkgs/by-name/ut/utsushi-networkscan/package.nix
index 2a9e882def4c..54177ed789c3 100644
--- a/pkgs/by-name/ut/utsushi-networkscan/package.nix
+++ b/pkgs/by-name/ut/utsushi-networkscan/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://support.epson.net/linux/en/imagescanv3.php";
+    homepage = "https://gitlab.com/utsushi/imagescan";
     description = "Network scan plugin for ImageScan v3";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
