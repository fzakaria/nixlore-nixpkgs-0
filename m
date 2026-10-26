From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fire: Drop OPNA2608 from meta.maintainers
Date: Mon, 26 Oct 2026 14:31:31 +0000
Message-ID: <579248.patch.daf8dc9aa2b5@nixpkgs.nixlore.dev>
In-Reply-To: <579248@nixpkgs.nixlore.dev>
References: <579248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579248/commits/daf8dc9aa2b5f8d21f779bd8668138ceadb2d76c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 8891d587c8f7..b6d6dba9aeb5 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.bluewingsmusic.com/Fire";
     license = lib.licenses.agpl3Only; # Not clarified if Only or Plus
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
   }
   // lib.optionalAttrs withStandalone {
     mainProgram = "Fire";
