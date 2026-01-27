From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] taler-exchange: update denominations after breaking change in v1.0.15
Date: Tue, 27 Jan 2026 22:22:21 +0000
Message-ID: <484551.patch.0244dbec5d8b@nixpkgs.nixlore.dev>
In-Reply-To: <484551@nixpkgs.nixlore.dev>
References: <484551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484551/commits/0244dbec5d8b8120968734992b55c438f21b65b2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/finance/taler/exchange.nix  |  2 +-
 nixos/tests/taler/conf/taler-denominations.conf  | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
index 21e10d0f2002..66d8b3411365 100644
--- a/nixos/modules/services/finance/taler/exchange.nix
+++ b/nixos/modules/services/finance/taler/exchange.nix
@@ -91,7 +91,7 @@ in
       type = lib.types.lines;
       defaultText = "None, you must set this yourself.";
       example = ''
-        [COIN-KUDOS-n1-t1718140083]
+        [COIN_KUDOS-n1-t1718140083]
         VALUE = KUDOS:0.1
         DURATION_WITHDRAW = 7 days
         DURATION_SPEND = 2 years
diff --git a/nixos/tests/taler/conf/taler-denominations.conf b/nixos/tests/taler/conf/taler-denominations.conf
index e0c46ba9d6f6..ffb4a4c44793 100644
--- a/nixos/tests/taler/conf/taler-denominations.conf
+++ b/nixos/tests/taler/conf/taler-denominations.conf
@@ -1,4 +1,4 @@
-[COIN-KUDOS-n1-t1726827661]
+[COIN_KUDOS-n1-t1726827661]
 VALUE = KUDOS:0.1
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -10,7 +10,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n2-t1726827661]
+[COIN_KUDOS-n2-t1726827661]
 VALUE = KUDOS:0.2
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -22,7 +22,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n3-t1726827661]
+[COIN_KUDOS-n3-t1726827661]
 VALUE = KUDOS:0.4
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -34,7 +34,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n4-t1726827661]
+[COIN_KUDOS-n4-t1726827661]
 VALUE = KUDOS:0.8
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -46,7 +46,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n5-t1726827661]
+[COIN_KUDOS-n5-t1726827661]
 VALUE = KUDOS:1.6
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -58,7 +58,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n6-t1726827661]
+[COIN_KUDOS-n6-t1726827661]
 VALUE = KUDOS:3.2
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -70,7 +70,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n7-t1726827661]
+[COIN_KUDOS-n7-t1726827661]
 VALUE = KUDOS:6.4
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
@@ -82,7 +82,7 @@ FEE_REFUND = KUDOS:0
 RSA_KEYSIZE = 2048
 CIPHER = RSA
 
-[COIN-KUDOS-n8-t1726827661]
+[COIN_KUDOS-n8-t1726827661]
 VALUE = KUDOS:12.8
 DURATION_WITHDRAW = 7 days
 DURATION_SPEND = 2 years
