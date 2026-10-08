From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geth: Remove deprecated nousb command-line flag
Date: Thu, 08 Oct 2026 17:03:08 +0000
Message-ID: <571799.patch.f49708b8f932@nixpkgs.nixlore.dev>
In-Reply-To: <571799@nixpkgs.nixlore.dev>
References: <571799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571799/commits/f49708b8f9329820e2b3065ff0967f45bdf670ba
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB is disabled by default (https://github.com/ethereum/go-ethereum/pull/35021)
---
 nixos/modules/services/blockchain/ethereum/geth.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index f58ca9d9819a..e9405ee4bacf 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -215,7 +215,6 @@ in
                     port
                     maxpeers
                     ;
-                  nousb = true;
                   ipcdisable = true;
                   datadir = dataDir;
                   ${cfg.network} = true;
