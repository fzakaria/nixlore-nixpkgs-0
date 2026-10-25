From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.3 -> 3.6.4
Date: Sun, 25 Oct 2026 17:48:25 +0000
Message-ID: <578918.patch.5b21932dd610@nixpkgs.nixlore.dev>
In-Reply-To: <578918@nixpkgs.nixlore.dev>
References: <578918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578918/commits/5b21932dd61065d39ad2a78671334466e2869c69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68045a5b207f9793c89bda4cf5787faa3eb62053)
---
 pkgs/by-name/re/reposilite/package.nix  | 4 ++--
 pkgs/by-name/re/reposilite/plugins.json | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 34e5b7bb993b..efd607df7d1d 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.3";
+  version = "3.6.4";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-fJc8Et98svDcVtibcGSoVeJaLJl1qb1eO+2OxfeVqA8=";
+    hash = "sha256-hCjTJix0vA4MCsrcuCavsbiNAwTZhMS1s3jNV2eCCG0=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reposilite/plugins.json b/pkgs/by-name/re/reposilite/plugins.json
index e71968ba71ab..ac7bebb212ee 100644
--- a/pkgs/by-name/re/reposilite/plugins.json
+++ b/pkgs/by-name/re/reposilite/plugins.json
@@ -1,7 +1,7 @@
 {
-  "checksum": "sha256-uZTVXSw8TgW6Lt+VnVOaqTckZfxZajNjYam/yTrz12g=",
+  "checksum": "sha256-HprBnE5TAD9twBMlzLL96XgjDN+DFHt2z5+KR91Y1MU=",
   "groovy": "sha256-zs6hMErwtSwu8oPBiho2tDsR9xn2LaXG6mM14TK1F0k=",
   "migration": "sha256-WKL2tLNx86tXkjvoowzGrPnYrl7WlJtVeuyMwWq9gP0=",
-  "prometheus": "sha256-DIE0W6hZOrlH7zwml4ibM8bxEzORyNkfuSBoSpurpl8=",
+  "prometheus": "sha256-pzX8rTZ2vOg176wjecr3h7deB4lzSOT74syod4AxNF4=",
   "swagger": "sha256-Ugxi/iGej8UR7M8XXKW6h49++lGilVl6edTr5hjJF4s="
 }
