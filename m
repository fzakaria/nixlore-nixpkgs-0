From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] modem-manager-gui: fix homepage
Date: Sat, 26 Sep 2026 10:26:39 +0000
Message-ID: <567139.patch.09cfc0f1c745@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/09cfc0f1c745457b072de7f951290decf9f57aa7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modem-manager-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modem-manager-gui/package.nix b/pkgs/by-name/mo/modem-manager-gui/package.nix
index bece7293f5ed..8756d8eda82c 100644
--- a/pkgs/by-name/mo/modem-manager-gui/package.nix
+++ b/pkgs/by-name/mo/modem-manager-gui/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       functions. You can check balance of your SIM card, send or receive SMS
       messages, control mobile traffic consumption and more.
     '';
-    homepage = "https://linuxonly.ru/page/modem-manager-gui";
+    homepage = "https://salsa.debian.org/debian/modem-manager-gui";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       ahuzik
