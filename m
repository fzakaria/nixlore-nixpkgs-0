From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.webtorrent-mpv-hook: 1.4.4 -> 1.4.6
Date: Sun, 11 Jan 2026 09:52:19 +0000
Message-ID: <478972.patch.bdc033d76209@nixpkgs.nixlore.dev>
In-Reply-To: <478972@nixpkgs.nixlore.dev>
References: <478972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478972/commits/bdc033d76209fa9327d74a5483a34183ca608b49
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
index 64d51a4392bf..704e90fc0275 100644
--- a/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
+++ b/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
@@ -68,13 +68,13 @@ in
 
 buildNpmPackage rec {
   pname = "webtorrent-mpv-hook";
-  version = "1.4.4";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "mrxdst";
     repo = "webtorrent-mpv-hook";
     rev = "v${version}";
-    hash = "sha256-qFeQBVPZZFKkxz1fhK3+ah3TPDovklhhQwtv09TiSqo=";
+    hash = "sha256-p4Mggt3J8QOok/uj97eCchT7H9HPuDjoyV82MHHkkZM=";
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
@@ -85,7 +85,7 @@ buildNpmPackage rec {
     rm -rf src/bin.ts
   '';
 
-  npmDepsHash = "sha256-fKzXdbtxC2+63/GZdvPOxvBpQ5rzgvfseigOgpP1n5I=";
+  npmDepsHash = "sha256-tL+MAgiKhwygoAtZaA4nZJ5bq5W5jkYYxOF8Du0rBl8=";
   makeCacheWritable = true;
   npmFlags = [ "--ignore-scripts" ];
 
