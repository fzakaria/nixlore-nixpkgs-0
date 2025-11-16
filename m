From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tts-mod-vault: fix desktopItem naming
Date: Sun, 16 Nov 2025 20:13:20 +0000
Message-ID: <462354.patch.df3dd36053eb@nixpkgs.nixlore.dev>
In-Reply-To: <462354@nixpkgs.nixlore.dev>
References: <462354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462354/commits/df3dd36053eb38ce82a21693a34192f82e7c6657
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts-mod-vault/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
index 4f0e5c19a2ac..6464ce2ed4e8 100644
--- a/pkgs/by-name/tt/tts-mod-vault/package.nix
+++ b/pkgs/by-name/tt/tts-mod-vault/package.nix
@@ -21,9 +21,9 @@ flutter329.buildFlutterApplication rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "tts-mod-vault";
-      exec = "tts-mod-vault";
-      icon = "tts-mod-vault";
+      name = "tts_mod_vault";
+      exec = "tts_mod_vault";
+      icon = "tts_mod_vault";
       comment = "Tabletop Simulator Mod Vault";
       desktopName = "TTS Mod Vault";
       categories = [ "Utility" ];
@@ -33,7 +33,7 @@ flutter329.buildFlutterApplication rec {
   nativeBuildInputs = [ copyDesktopItems ];
 
   postInstall = ''
-    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/1024x1024/apps/tts-mod-vault.png
+    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/1024x1024/apps/tts_mod_vault.png
   '';
 
   meta = {
@@ -41,7 +41,7 @@ flutter329.buildFlutterApplication rec {
     homepage = "https://github.com/markomijic/TTS-Mod-Vault";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ esch ];
-    mainProgram = "tts-mod-vault";
+    mainProgram = "tts_mod_vault";
     platforms = lib.platforms.linux;
   };
 }
