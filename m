From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-sameboy: 0-unstable-2026-01-29 -> 0-unstable-2026-02-17
Date: Fri, 20 Feb 2026 22:34:57 +0000
Message-ID: <492603.patch.ddddd74f031e@nixpkgs.nixlore.dev>
In-Reply-To: <492603@nixpkgs.nixlore.dev>
References: <492603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492603/commits/ddddd74f031e2ed49d1f16ea3422ccf82dfa68a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-sameboy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
index db5e2315a82b..05872a1bfff9 100644
--- a/pkgs/by-name/hi/highscore-sameboy/package.nix
+++ b/pkgs/by-name/hi/highscore-sameboy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-sameboy";
-  version = "0-unstable-2026-01-29";
+  version = "0-unstable-2026-02-17";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "SameBoy";
-    rev = "00922fa99b723aae3837d9e2eecb28cbeaca1b59";
-    hash = "sha256-FkJ2VOY6Na73gIpu1MrK37Lo/aHfWKOwnFsXRuKHKsI=";
+    rev = "aae1571db7de438638d4180dc451b1b348d5a135";
+    hash = "sha256-PZNWzN/C6QPTgNLIsN55cE/3DyfcUdUknAUjxZ7sJvA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
