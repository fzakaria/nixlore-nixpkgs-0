From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cursor-cli: 0-unstable-2026-11-22 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 04:33:46 +0000
Message-ID: <600623.patch.0a1ac9115bf0@nixpkgs.nixlore.dev>
In-Reply-To: <600623@nixpkgs.nixlore.dev>
References: <600623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600623/commits/0a1ac9115bf0a16695d6be89e60e8be5dcff5006
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cursor-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cu/cursor-cli/package.nix b/pkgs/by-name/cu/cursor-cli/package.nix
index 070d19ecead2..f52341a9f334 100644
--- a/pkgs/by-name/cu/cursor-cli/package.nix
+++ b/pkgs/by-name/cu/cursor-cli/package.nix
@@ -10,22 +10,22 @@ let
   inherit (stdenv) hostPlatform;
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://downloads.cursor.com/lab/2026.11.22-e9042b2/linux/x64/agent-cli-package.tar.gz";
-      hash = "sha256-dmOxxdG1bgle+OI77zjWbfbP1mXEhzRwIU4OQR8Pl7M=";
+      url = "https://downloads.cursor.com/lab/2026.12.10-bbb5732/linux/x64/agent-cli-package.tar.gz";
+      hash = "sha256-BcxGCdQVuJ0u8IdznZjAjBzvjgH5b/r46tdmurd5TfU=";
     };
     aarch64-linux = fetchurl {
-      url = "https://downloads.cursor.com/lab/2026.11.22-e9042b2/linux/arm64/agent-cli-package.tar.gz";
-      hash = "sha256-e33QAg+5oqnh5+Pzni+fUS0d2VdxdOzaiqgqwx28lWU=";
+      url = "https://downloads.cursor.com/lab/2026.12.10-bbb5732/linux/arm64/agent-cli-package.tar.gz";
+      hash = "sha256-hnECqMBj8d/5MzxEPrfwSkw6RGuumk8DIn1jr6cDlcw=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://downloads.cursor.com/lab/2026.11.22-e9042b2/darwin/arm64/agent-cli-package.tar.gz";
-      hash = "sha256-kvOeRIIYiXU4vYAc2wHWkQarN6hqrz3A5rVRWcebdeI=";
+      url = "https://downloads.cursor.com/lab/2026.12.10-bbb5732/darwin/arm64/agent-cli-package.tar.gz";
+      hash = "sha256-z1D/113RRoK+l8ywPHSCxoOv6rArSC+5zucM+1YCY38=";
     };
   };
 in
 stdenv.mkDerivation {
   pname = "cursor-cli";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-10";
 
   src = sources.${hostPlatform.system};
 
