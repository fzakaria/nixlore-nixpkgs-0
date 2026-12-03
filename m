From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: 2.12.0 -> 3.0.1
Date: Thu, 03 Dec 2026 11:25:34 +0000
Message-ID: <597034.patch.41446822790c@nixpkgs.nixlore.dev>
In-Reply-To: <597034@nixpkgs.nixlore.dev>
References: <597034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597034/commits/41446822790c9fc8135391ca16b0dfeb94d849b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wp-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wp-cli/package.nix b/pkgs/by-name/wp/wp-cli/package.nix
index a5858c44d159..6d8dd0f156bb 100644
--- a/pkgs/by-name/wp/wp-cli/package.nix
+++ b/pkgs/by-name/wp/wp-cli/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "2.12.0";
+  version = "3.0.1";
 
   completion = fetchurl {
     url = "https://raw.githubusercontent.com/wp-cli/wp-cli/v${version}/utils/wp-completion.bash";
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/wp-cli/wp-cli/releases/download/v${version}/wp-cli-${version}.phar";
-    hash = "sha256-zjTd2Dj3NR1nWQaNCXk/JnVUY7SkYQpaXAqXtoIg2Fw=";
+    hash = "sha256-n6MBpaSYGKvHf1oMcGVpeEh878UxUMGrw6wlYtczoWE=";
   };
 
   dontUnpack = true;
