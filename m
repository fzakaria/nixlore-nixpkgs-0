From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/58] strfry: correct license to GPL-3.0-or-later
Date: Sat, 26 Sep 2026 23:29:39 +0000
Message-ID: <567277.patch.a1110c75e1c4@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/a1110c75e1c41185cfc9d98dc7559aa273015684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strfry/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
index f9ed884fbcc7..2c3bd07f03d8 100644
--- a/pkgs/by-name/st/strfry/package.nix
+++ b/pkgs/by-name/st/strfry/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     description = "Nostr relay implementation in C++";
     homepage = "https://github.com/hoytech/strfry";
     mainProgram = "strfry";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ felixzieger ];
     platforms = lib.platforms.linux;
   };
