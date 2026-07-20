From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coinmp: adopt
Date: Mon, 20 Jul 2026 18:42:33 +0000
Message-ID: <543936.patch.b069627edb56@nixpkgs.nixlore.dev>
In-Reply-To: <543936@nixpkgs.nixlore.dev>
References: <543936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543936/commits/b069627edb56ac1ac99d7fe940e93f8d2f0ffd9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7357fd5ff7025c66b29c7efb5b5ccc2224d4c70)
---
 pkgs/by-name/co/coinmp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coinmp/package.nix b/pkgs/by-name/co/coinmp/package.nix
index 46959b52690a..4b90f42a304b 100644
--- a/pkgs/by-name/co/coinmp/package.nix
+++ b/pkgs/by-name/co/coinmp/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://projects.coin-or.org/CoinMP/";
     description = "COIN-OR lightweight API for COIN-OR libraries CLP, CBC, and CGL";
+    maintainers = with lib.maintainers; [ coolcuber ];
     platforms = lib.platforms.unix;
     license = lib.licenses.epl10;
   };
