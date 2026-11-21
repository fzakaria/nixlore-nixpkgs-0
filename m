From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-cli: 0.13.0 -> 0.14.1
Date: Sat, 21 Nov 2026 14:11:02 +0000
Message-ID: <591335.patch.b5f1cd9c5dd3@nixpkgs.nixlore.dev>
In-Reply-To: <591335@nixpkgs.nixlore.dev>
References: <591335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591335/commits/b5f1cd9c5dd399c02c400bb0c444628e155640fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
index 451f3c892dea..3ac11bd21cdb 100644
--- a/pkgs/by-name/ko/kotlin-cli/package.nix
+++ b/pkgs/by-name/ko/kotlin-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin-cli";
-  version = "0.13.0";
+  version = "0.14.1";
 
   src = fetchurl {
     url = "https://packages.jetbrains.team/maven/p/amper/amper/org/jetbrains/kotlin/kotlin-cli/${finalAttrs.version}/kotlin-cli-${finalAttrs.version}-dist.tgz";
-    hash = "sha256-+oK5hy3PoE0myPgA8z1ZfJn7/9dHoOm7zjqeRCSzpYg=";
+    hash = "sha256-OftffgvVFIoC9VGeiNeHUvsE5xndsIYlj/V+lNg8D8s=";
   };
   sourceRoot = ".";
   dontBuild = true;
