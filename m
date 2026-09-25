From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] losslessaudiochecker: remove homepage
Date: Fri, 25 Sep 2026 21:51:12 +0000
Message-ID: <566973.patch.75b933ecbb0a@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/75b933ecbb0a147477921fc8384abd84fb96e321
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslessaudiochecker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslessaudiochecker/package.nix b/pkgs/by-name/lo/losslessaudiochecker/package.nix
index 35633d62aa8d..d55eb8011310 100644
--- a/pkgs/by-name/lo/losslessaudiochecker/package.nix
+++ b/pkgs/by-name/lo/losslessaudiochecker/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Utility to check whether audio is truly lossless or not";
-    homepage = "https://losslessaudiochecker.com";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
