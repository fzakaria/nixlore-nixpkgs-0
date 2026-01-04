From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-sameboy: 0-unstable-2025-12-31 -> 0-unstable-2026-01-04
Date: Sun, 04 Jan 2026 00:42:30 +0000
Message-ID: <476749.patch.d5ad7178b334@nixpkgs.nixlore.dev>
In-Reply-To: <476749@nixpkgs.nixlore.dev>
References: <476749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476749/commits/d5ad7178b33484886e345d3096b0b5a7a8df2e50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-sameboy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
index 037aa861820b..300624458360 100644
--- a/pkgs/by-name/hi/highscore-sameboy/package.nix
+++ b/pkgs/by-name/hi/highscore-sameboy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-sameboy";
-  version = "0-unstable-2025-12-31";
+  version = "0-unstable-2026-01-04";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "SameBoy";
-    rev = "80e1d0b5aef4098539979a4670882d590ac9a1ca";
-    hash = "sha256-Fp9GODDu0170NoCHCfX5+vs8hQccS/P1N4jM+L784+o=";
+    rev = "80578af6531ac2da2a9ba76318e8e1dab856fabe";
+    hash = "sha256-LB0HTcTNEe9WlxTi8xwYsbas0SX6Cs2VNo/ljyrcxzQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
