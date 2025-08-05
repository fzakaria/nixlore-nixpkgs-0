From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ibus: add meta.mainProgram"
Date: Tue, 05 Aug 2025 11:25:30 +0000
Message-ID: <431141.patch.49bf0dc94956@nixpkgs.nixlore.dev>
In-Reply-To: <431141@nixpkgs.nixlore.dev>
References: <431141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431141/commits/49bf0dc94956bef36f8d0255f30643b163ba1f2c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 92ff966a5bc1..e38289e360b1 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -234,7 +234,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Intelligent Input Bus, input method framework";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
-    mainProgram = "ibus";
     maintainers = with lib.maintainers; [ ttuegel ];
   };
 })
