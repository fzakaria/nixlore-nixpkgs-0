From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-sameboy: 0-unstable-2026-01-05 -> 0-unstable-2026-01-29
Date: Fri, 30 Jan 2026 09:21:24 +0000
Message-ID: <485264.patch.068987be26b5@nixpkgs.nixlore.dev>
In-Reply-To: <485264@nixpkgs.nixlore.dev>
References: <485264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485264/commits/068987be26b52daf9b8a9a0dc542a18bcfeb9e44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-sameboy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
index 7a807719b8ab..db5e2315a82b 100644
--- a/pkgs/by-name/hi/highscore-sameboy/package.nix
+++ b/pkgs/by-name/hi/highscore-sameboy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-sameboy";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-01-29";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "SameBoy";
-    rev = "8c9700abf0bbff49003540ddbe339110bf0b05a9";
-    hash = "sha256-IEuqc2pTWHE5nwgANPcsuufE2U5VsqGQr63ikH47BO4=";
+    rev = "00922fa99b723aae3837d9e2eecb28cbeaca1b59";
+    hash = "sha256-FkJ2VOY6Na73gIpu1MrK37Lo/aHfWKOwnFsXRuKHKsI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
