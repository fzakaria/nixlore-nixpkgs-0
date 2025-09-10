From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] btcpayserver: 2.1.6 -> 2.2.1
Date: Wed, 10 Sep 2025 08:57:33 +0000
Message-ID: <441715.patch.bb17ba9b9841@nixpkgs.nixlore.dev>
In-Reply-To: <441715@nixpkgs.nixlore.dev>
References: <441715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441715/commits/bb17ba9b984150d76363816ccf3270558e7bcb45
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcpayserver/deps.json   | 36 ++++++------------------
 pkgs/by-name/bt/btcpayserver/package.nix |  4 +--
 2 files changed, 10 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/bt/btcpayserver/deps.json b/pkgs/by-name/bt/btcpayserver/deps.json
index 1ec7f297a28b..261397ae32da 100644
--- a/pkgs/by-name/bt/btcpayserver/deps.json
+++ b/pkgs/by-name/bt/btcpayserver/deps.json
@@ -36,8 +36,8 @@
   },
   {
     "pname": "BIP78.Sender",
-    "version": "0.2.4",
-    "hash": "sha256-4D1894cwcj+Wf7tm+u5cC/H3JdxDSxLz4hHr7ygkqLo="
+    "version": "0.2.5",
+    "hash": "sha256-4NoELK+s5nklvsKYYI23fC/h7CaaKiomWl9kSRCyNlE="
   },
   {
     "pname": "BouncyCastle.Cryptography",
@@ -99,16 +99,6 @@
     "version": "1.5.8",
     "hash": "sha256-pISNuSZW/B0MZ5VkW8nHAENTOUoFI+YfvrubD/vh74w="
   },
-  {
-    "pname": "BTCPayServer.NETCore.Plugins",
-    "version": "1.4.4",
-    "hash": "sha256-1LQGTEK/5NrUIAuWimKJofDth8dsjOZKlGkUsGq+YGY="
-  },
-  {
-    "pname": "BTCPayServer.NETCore.Plugins.Mvc",
-    "version": "1.4.4",
-    "hash": "sha256-VEcPjbwrApQOIqtjbewGjNx7ZFiB4ztVYDwQfWqRtc4="
-  },
   {
     "pname": "BTCPayServer.NTag424",
     "version": "1.0.25",
@@ -706,23 +696,13 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "7.0.50",
-    "hash": "sha256-l3H70u5OAbd2hevX/yeVBdQyee/dUn5mp4iGvTnTcjk="
-  },
-  {
-    "pname": "NBitcoin",
-    "version": "8.0.13",
-    "hash": "sha256-x7vMEgk5JXfGGNWfoclCwAbnx1mtlgbxl0HC0B/iV2E="
-  },
-  {
-    "pname": "NBitcoin.Altcoins",
-    "version": "3.0.33",
-    "hash": "sha256-0RYmRKcluGwfTEcOEmoREC/9CgECEi7piQZetMXHOxI="
+    "version": "9.0.0",
+    "hash": "sha256-FLqOA3Axa2Xyz7MRgXPnbIQHwMcuKqduTJrUt87/W8Q="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "4.0.8",
-    "hash": "sha256-n1e0BUhXl3D/fn1DbCdbelYfys2fc7+ZABazhUWxzo4="
+    "version": "5.0.0",
+    "hash": "sha256-3dPvHLcVvM26NW1MHcZeHkoIFm/ypcpiv+W948ff1ys="
   },
   {
     "pname": "NBitpayClient",
@@ -731,8 +711,8 @@
   },
   {
     "pname": "NBXplorer.Client",
-    "version": "4.3.9",
-    "hash": "sha256-PSQfKk2kW0O0PB+JyjCaDx/aijNcfdmfj9dzb/fdxl8="
+    "version": "5.0.5",
+    "hash": "sha256-vUP1bGd5iw3roNcvG525JV3SnL/6eXIqjvJKxdy+7dY="
   },
   {
     "pname": "NETStandard.Library",
diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index 66c40a01bf04..4a6b48ac2441 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "btcpayserver";
-  version = "2.1.6";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "btcpayserver";
     tag = "v${version}";
-    hash = "sha256-zMCjG8baQeXYLgiSr1jqHxvyeeVDiOZXOq/8MQiggCI=";
+    hash = "sha256-W6344r+Doz2aiYebeY3+UkFW7dq4aH/GUGqYyxnK4II=";
   };
 
   projectFile = "BTCPayServer/BTCPayServer.csproj";
