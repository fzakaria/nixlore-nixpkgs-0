From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dwarf-fortress: remove ncfavier as maintainer
Date: Mon, 02 Feb 2026 23:42:58 +0000
Message-ID: <486423.patch.6deb8cec5a32@nixpkgs.nixlore.dev>
In-Reply-To: <486423@nixpkgs.nixlore.dev>
References: <486423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486423/commits/6deb8cec5a329d7b7ba555f505e61a05a8982fa4
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 1 -
 pkgs/games/dwarf-fortress/game.nix           | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 25530140c90a..23bf1b462982 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -262,7 +262,6 @@ stdenv.mkDerivation {
       robbinch
       a1russell
       numinit
-      ncfavier
     ];
   };
 }
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index 1fd93ff69036..eb3469b519ab 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -196,7 +196,6 @@ stdenv.mkDerivation {
       roconnor
       numinit
       shazow
-      ncfavier
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
