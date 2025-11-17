From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-optimize-level-2: 0.3.5-unstable-2022-04-05 -> 0.3.4-unstable-2022-04-05
Date: Mon, 17 Nov 2025 00:35:04 +0000
Message-ID: <462422.patch.8818f1b6b3c4@nixpkgs.nixlore.dev>
In-Reply-To: <462422@nixpkgs.nixlore.dev>
References: <462422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462422/commits/8818f1b6b3c499eb739198d1886af260d08b4535
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/elm-optimize-level-2/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
index f72119f41d9a..dcc5777d4127 100644
--- a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "elm-optimize-level-2";
-  version = "0.3.5-unstable-2022-04-05";
+  version = "0.3.4-unstable-2022-04-05";
 
   src = fetchFromGitHub {
     owner = "mdgriffith";
