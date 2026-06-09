From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ashuffle: drop tcbravo as a maintainer
Date: Tue, 09 Jun 2026 08:06:40 +0000
Message-ID: <529812.patch.2bd4cc9cbf5a@nixpkgs.nixlore.dev>
In-Reply-To: <529812@nixpkgs.nixlore.dev>
References: <529812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529812/commits/2bd4cc9cbf5a15536ac21f67deafcac3d661b31d
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashuffle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/ashuffle/package.nix b/pkgs/by-name/as/ashuffle/package.nix
index fbcb48a746e4..7f0c11480197 100644
--- a/pkgs/by-name/as/ashuffle/package.nix
+++ b/pkgs/by-name/as/ashuffle/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/joshkunz/ashuffle";
     description = "Automatic library-wide shuffle for mpd";
-    maintainers = [ lib.maintainers.tcbravo ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
     mainProgram = "ashuffle";
