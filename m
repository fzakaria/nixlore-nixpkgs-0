From: "cybermanu84" <cybermanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ccxt: init at 4.5.20
Date: Mon, 24 Nov 2025 21:47:55 +0000
Message-ID: <464708.patch.f3e3fb0bd485@nixpkgs.nixlore.dev>
In-Reply-To: <464708@nixpkgs.nixlore.dev>
References: <464708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464708/commits/f3e3fb0bd4858a2c4caa3e5764879ce5dffd1719
X-GitHub-Login: cybermanu84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ccxt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
index c51463826931..dd81c720c41a 100644
--- a/pkgs/development/python-modules/ccxt/default.nix
+++ b/pkgs/development/python-modules/ccxt/default.nix
@@ -51,5 +51,6 @@ buildPythonPackage rec {
     description = "Cryptocurrency trading library";
     homepage = "https://github.com/ccxt/ccxt";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cybermanu84 ]; 
   };
 }
