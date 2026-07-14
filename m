From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.discord-rich-presence: 1.0.0 -> 2.0.0
Date: Tue, 14 Jul 2026 14:47:34 +0000
Message-ID: <541824.patch.4565806cec79@nixpkgs.nixlore.dev>
In-Reply-To: <541824@nixpkgs.nixlore.dev>
References: <541824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541824/commits/4565806cec79c2e186c1e61331648e23ff00225f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/navidrome/discord-rich-presence-plugin/releases/tag/v2.0.0
(cherry picked from commit 810a37520c64b056129c00c43ac0da9d412a4934)
---
 .../na/navidrome/plugins/discord-rich-presence/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
index 07ebe9440af5..1aee85c00051 100644
--- a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNavidromePlugin rec {
   pname = "discord-rich-presence-plugin";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = pkgs.fetchFromGitHub {
     owner = "navidrome";
     repo = "discord-rich-presence-plugin";
     tag = "v${version}";
-    hash = "sha256-YH1K6uagIloQQ4gdezKMAfx9KbGL9chiTx/i8CiH4io=";
+    hash = "sha256-j4iGymXH9JstPGdpPl5TFLiH8ShfE46U+BZk1n7a2yQ=";
   };
 
-  vendorHash = "sha256-M5dI0gNfy2x9IVN1284pdvUaCui0sgxFCC+9weq2ipM=";
+  vendorHash = "sha256-5ZlqyUa+UcLCBdLQaYAlb818Y8sOENjIFfb2hpRsbpQ=";
 
   meta = {
     description = "Displays your currently playing track in your Discord status";
