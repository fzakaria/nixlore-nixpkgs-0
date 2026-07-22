From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] lightdm-enso-os-greeter: mark as broken
Date: Wed, 22 Jul 2026 18:48:12 +0000
Message-ID: <544639.patch.4a2d4ebe6277@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/4a2d4ebe62773670d6e8a2eb53dfe002580c84d4
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightdm-enso-os-greeter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
index 91bbedc0e5dd..8141837baafa 100644
--- a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/nick92/Enso-OS";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3;
+    broken = true; # Segfaults when typing any input into the password box
     maintainers = with lib.maintainers; [
       eadwu
     ];
