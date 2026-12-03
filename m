From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] highscore-{blastem,desmume,gearsystem}: add removal messages
Date: Thu, 03 Dec 2026 17:16:54 +0000
Message-ID: <597118.patch.2c0b9c475929@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/2c0b9c47592958fe9665bde38779656b21d345ec
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/top-level/aliases.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8796f1b41576..c6867897cd05 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1260,6 +1260,9 @@ mapAliases {
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
   hifiscan = throw "'hifiscan' has been removed due to being archived upstream."; # Added 2026-08-22
   highlight-assertions = throw "'highlight-assertions' has been removed due to lack of upstream maintenance."; # Added 2026-10-15
+  highscore-blastem = throw "'highscore-blastem' has been removed because upstream replaced it with Genesis Plus GX, use 'highscore-genesis-plus-gx' instead"; # Added 2026-12-03
+  highscore-desmume = throw "'highscore-desmume' has been removed because upstream replaced it with melonDS, use 'highscore-melonds' instead"; # Added 2026-12-03
+  highscore-gearsystem = throw "'highscore-gearsystem' has been removed because upstream replaced it with Genesis Plus GX, use 'highscore-genesis-plus-gx' instead"; # Added 2026-12-03
   hime = throw "hime has been removed because no active release after November 2020, please use `fcitx5` instead."; # Added 2026-10-28
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
