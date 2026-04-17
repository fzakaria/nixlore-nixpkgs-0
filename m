From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.finvizfinance: fix bulid
Date: Fri, 17 Apr 2026 21:51:15 +0000
Message-ID: <511021.patch.d1d6c573fe36@nixpkgs.nixlore.dev>
In-Reply-To: <511021@nixpkgs.nixlore.dev>
References: <511021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511021/commits/d1d6c573fe36f94fbbd2809cac1a4d85d0fb809f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/finvizfinance/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/finvizfinance/default.nix b/pkgs/development/python-modules/finvizfinance/default.nix
index 4c9dc24151cf..d6b74f499aaa 100644
--- a/pkgs/development/python-modules/finvizfinance/default.nix
+++ b/pkgs/development/python-modules/finvizfinance/default.nix
@@ -45,13 +45,15 @@ buildPythonPackage rec {
     # Tests require network access
     "test_finvizfinance_calendar"
     "test_finvizfinance_crypto"
-    "test_forex_performance_percentage"
-    "test_group_overview"
+    "test_finvizfinance_finvizfinance"
     "test_finvizfinance_insider"
     "test_finvizfinance_news"
-    "test_finvizfinance_finvizfinance"
-    "test_statements"
+    "test_forex_performance_percentage"
+    "test_group_overview"
     "test_screener_overview"
+    "test_statements"
+    "test_ticker_etf_holders_returns_list"
+    "test_ticker_peer_returns_list"
   ];
 
   meta = {
