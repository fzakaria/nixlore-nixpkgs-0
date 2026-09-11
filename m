From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemacrawler: 17.14.1 -> 18.0.1
Date: Fri, 11 Sep 2026 14:46:18 +0000
Message-ID: <562314.patch.bdb9065c56e5@nixpkgs.nixlore.dev>
In-Reply-To: <562314@nixpkgs.nixlore.dev>
References: <562314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562314/commits/bdb9065c56e5960f03cfbf68aacc5d0610bd7220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemacrawler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index e01fe1ac6553..13a4e0c0de9f 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemacrawler";
-  version = "17.14.1";
+  version = "18.0.1";
 
   src = fetchzip {
     url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
-    hash = "sha256-kvI8+fpijubWlSE/1RywGssg8crr1xwiL0/Uw/K1H24=";
+    hash = "sha256-eo5AfHwtziw5J0HevPceCkVcDV3UN/r/QZqjXFg+FdM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
