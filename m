From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coinmp: adopt
Date: Mon, 20 Jul 2026 14:27:59 +0000
Message-ID: <543866.patch.b7357fd5ff70@nixpkgs.nixlore.dev>
In-Reply-To: <543866@nixpkgs.nixlore.dev>
References: <543866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543866/commits/b7357fd5ff7025c66b29c7efb5b5ccc2224d4c70
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
