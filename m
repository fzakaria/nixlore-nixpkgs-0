From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: mark as broken
Date: Tue, 26 Aug 2025 15:25:17 +0000
Message-ID: <437151.patch.0aaefe9c102a@nixpkgs.nixlore.dev>
In-Reply-To: <437151@nixpkgs.nixlore.dev>
References: <437151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437151/commits/0aaefe9c102a35b901248a017fb2c2f2f43e0266
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index f00570d168aa..3f7f600677b9 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -117,6 +117,7 @@ stdenvNoCC.mkDerivation rec {
     changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v${version}";
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
+    broken = true; # Repository for yandex-music-linux (https://github.com/cucumber-sp/yandex-music-linux/) keeps moving tags and breaking hashes.
     maintainers = with lib.maintainers; [ shved ];
   };
 }
