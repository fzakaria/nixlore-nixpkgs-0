From: "LostInTheLogs" <110467150+LostInTheLogs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitter-color-emoji: fix country flag emojis
Date: Fri, 09 Oct 2026 15:47:45 +0000
Message-ID: <572167.patch.9256dac24a62@nixpkgs.nixlore.dev>
In-Reply-To: <572167@nixpkgs.nixlore.dev>
References: <572167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572167/commits/9256dac24a62df51db3854916f2b7a4cadf922a6
X-GitHub-Login: vodfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitter-color-emoji/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tw/twitter-color-emoji/package.nix b/pkgs/by-name/tw/twitter-color-emoji/package.nix
index af20f1ed186b..6b31c1dec378 100644
--- a/pkgs/by-name/tw/twitter-color-emoji/package.nix
+++ b/pkgs/by-name/tw/twitter-color-emoji/package.nix
@@ -65,6 +65,7 @@ stdenvNoCC.mkDerivation rec {
   makeFlags = [
     "EMOJI=TwitterColorEmoji"
     "EMOJI_SRC_DIR=${twemojiSrc.name}/assets/72x72"
+    "FLAGS="
     "BODY_DIMENSIONS=76x72"
     # twemoji contains some codepoints noto doesn't like
     "BYPASS_SEQUENCE_CHECK=True"
