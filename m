From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] utsushi-networkscan: remove homepage
Date: Sat, 26 Sep 2026 10:25:02 +0000
Message-ID: <567137.patch.3b49f613880f@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/3b49f613880f0ccc33c18303b19b2bd31820a8cc
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utsushi-networkscan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ut/utsushi-networkscan/package.nix b/pkgs/by-name/ut/utsushi-networkscan/package.nix
index 2a9e882def4c..31056e4e4178 100644
--- a/pkgs/by-name/ut/utsushi-networkscan/package.nix
+++ b/pkgs/by-name/ut/utsushi-networkscan/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://support.epson.net/linux/en/imagescanv3.php";
     description = "Network scan plugin for ImageScan v3";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
