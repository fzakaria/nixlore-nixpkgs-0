From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayr: 0.28.2 -> 0.28.3
Date: Tue, 08 Sep 2026 00:37:48 +0000
Message-ID: <561102.patch.db7d66e1322f@nixpkgs.nixlore.dev>
In-Reply-To: <561102@nixpkgs.nixlore.dev>
References: <561102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561102/commits/db7d66e1322fb3904df7f949d21738e4b97d5016
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swayr/package.nix b/pkgs/by-name/sw/swayr/package.nix
index 00ee429a6385..17c2467d23cd 100644
--- a/pkgs/by-name/sw/swayr/package.nix
+++ b/pkgs/by-name/sw/swayr/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swayr";
-  version = "0.28.2";
+  version = "0.28.3";
 
   src = fetchFromSourcehut {
     owner = "~tsdh";
     repo = "swayr";
     rev = "swayr-${finalAttrs.version}";
-    hash = "sha256-uT8MYgH9kANQ0t+7jqjOOvQIZf5ImdQruZLLlCejwcc=";
+    hash = "sha256-FbkOJzfma0kmiSyAmBkHyD1mVlOTIcB6Xh/fiSB95BE=";
   };
 
-  cargoHash = "sha256-Aj4U2xyfNhf3HDSEd1SQ5TyO2MXn2/hrfnG0ZayzMtU=";
+  cargoHash = "sha256-4d0G8YsgZ3yMXnOS2oPfXCYBQnYDSnws0FaleN/RUeg=";
 
   patches = [
     ./icon-paths.patch
