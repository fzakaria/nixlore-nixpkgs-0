From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duckstation: 0.1-10413 -> 0.1-10693
Date: Sat, 14 Feb 2026 14:51:21 +0000
Message-ID: <490411.patch.e17d67e73f53@nixpkgs.nixlore.dev>
In-Reply-To: <490411@nixpkgs.nixlore.dev>
References: <490411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490411/commits/e17d67e73f53a3a0e9e1434042b1f1dcf658d3e7
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix  |  4 ++--
 pkgs/by-name/du/duckstation/sources.json | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 62c3307fbbf7..1e5d3f8efc95 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -60,14 +60,14 @@ let
 
   linuxDrv = llvmPackages.stdenv.mkDerivation (finalAttrs: {
     pname = "duckstation";
-    version = "0.1-10413";
+    version = "0.1-10693";
 
     src = fetchFromGitHub {
       owner = "stenzek";
       repo = "duckstation";
       tag = "v${finalAttrs.version}";
       deepClone = true;
-      hash = "sha256-ksmxdYLFWYIA3Kp8dztyN4UxeJFvpNRmN79TspwZHuw=";
+      hash = "sha256-vDuiy3fmMsFpomgAUyTnt1vY/zjdVoH56UrFfuEwy6Q=";
 
       postFetch = ''
         cd $out
diff --git a/pkgs/by-name/du/duckstation/sources.json b/pkgs/by-name/du/duckstation/sources.json
index ced0c94438c6..05ecbbd2087b 100644
--- a/pkgs/by-name/du/duckstation/sources.json
+++ b/pkgs/by-name/du/duckstation/sources.json
@@ -1,7 +1,7 @@
 {
   "duckstation": {
-    "version": "0.1-10413",
-    "hash_darwin": "sha256-TGXLpbTFkrFQ42LpRx0TKBsbdIRuYtseR+v3W/t9M10="
+    "version": "0.1-10693",
+    "hash_darwin": "sha256-E63TIiS2uJ5Y4IogI8E7S6yVnXOqLLOM9Dbv58se7KI="
   },
   "discord_rpc": {
     "rev": "cc59d26d1d628fbd6527aac0ac1d6301f4978b92",
@@ -12,8 +12,8 @@
     "hash": "sha256-7PVrpS69pI5mi4aM1eNTAzZCMq6vuVl3mhTrc4U942w="
   },
   "chtdb": {
-    "date": "2025-12-31",
-    "rev": "696e985e027d8d43a84c65bd349802dfe0944674",
-    "hash": "sha256-4t0x0YYp7rURBqVWyMZpnOATpIYoILQagyMASaSWKWM="
+    "date": "2026-02-14",
+    "rev": "3ec3c5024aee424ce26e3b031ec68a790f29b094",
+    "hash": "sha256-HmgcUyo/otRWY0M69Lh9KVqZ97ERHg6Ts7rAir7elQ0="
   }
 }
