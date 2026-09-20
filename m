From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-firmware: remove hmenke from maintainers
Date: Sun, 20 Sep 2026 17:46:21 +0000
Message-ID: <565294.patch.bcdca99c5a2f@nixpkgs.nixlore.dev>
In-Reply-To: <565294@nixpkgs.nixlore.dev>
References: <565294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565294/commits/bcdca99c5a2f9b1a565f2c1943cc4502dad9488a
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have a machine with a soundcard supported by sof-firmware, so I
cannot test the functionality of package updates anymore.
---
 pkgs/by-name/so/sof-firmware/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/sof-firmware/package.nix b/pkgs/by-name/so/sof-firmware/package.nix
index 63b9dbb8769b..beff94c715e4 100644
--- a/pkgs/by-name/so/sof-firmware/package.nix
+++ b/pkgs/by-name/so/sof-firmware/package.nix
@@ -39,7 +39,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       lblasc
       evenbrenden
-      hmenke
     ];
     platforms = with lib.platforms; linux;
     sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
