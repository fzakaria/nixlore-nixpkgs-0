From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ninjabrain-bot: fix icon lookup
Date: Thu, 17 Sep 2026 12:27:10 +0000
Message-ID: <564197.patch.f4ecb901e84a@nixpkgs.nixlore.dev>
In-Reply-To: <564197@nixpkgs.nixlore.dev>
References: <564197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564197/commits/f4ecb901e84aa007d086427ce05f23312d0ad325
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rine Amakawa <Misaka13514@gmail.com>
(cherry picked from commit 5e89b200f9ee660abaab1097b7d7f194edd69c45)
---
 pkgs/by-name/ni/ninjabrain-bot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index 655bedd3eb0b..3935ba287790 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -58,6 +58,7 @@ maven.buildMavenPackage (finalAttrs: {
 
     install -Dm444 target/ninjabrainbot-${finalAttrs.version}-jar-with-dependencies.jar $out/share/java/ninjabrain-bot.jar
 
+    install -Dm644 src/main/resources/icon.png $out/share/icons/hicolor/512x512/apps/ninjabrain-bot.png
     install -Dm644 src/main/resources/icon.png $out/share/icons/hicolor/640x640/apps/ninjabrain-bot.png
 
     # Swing text rendering varies outside full desktop environments.
