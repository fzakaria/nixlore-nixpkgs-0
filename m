From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninjabrain-bot: fix icon lookup
Date: Mon, 31 Aug 2026 12:58:37 +0000
Message-ID: <558386.patch.5e89b200f9ee@nixpkgs.nixlore.dev>
In-Reply-To: <558386@nixpkgs.nixlore.dev>
References: <558386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558386/commits/5e89b200f9ee660abaab1097b7d7f194edd69c45
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rine Amakawa <Misaka13514@gmail.com>
---
 pkgs/by-name/ni/ninjabrain-bot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index 256ae4ede840..bb822425ef98 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -58,6 +58,7 @@ maven.buildMavenPackage (finalAttrs: {
 
     install -Dm444 target/ninjabrainbot-${finalAttrs.version}-jar-with-dependencies.jar $out/share/java/ninjabrain-bot.jar
 
+    install -Dm644 src/main/resources/icon.png $out/share/icons/hicolor/512x512/apps/ninjabrain-bot.png
     install -Dm644 src/main/resources/icon.png $out/share/icons/hicolor/640x640/apps/ninjabrain-bot.png
 
     # Swing text rendering varies outside full desktop environments.
