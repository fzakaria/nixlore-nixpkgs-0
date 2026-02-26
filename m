From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yfinance: 1.5.1 -> 1.7.0
Date: Thu, 26 Feb 2026 09:56:07 +0000
Message-ID: <494311.patch.5d4a17e2f05c@nixpkgs.nixlore.dev>
In-Reply-To: <494311@nixpkgs.nixlore.dev>
References: <494311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494311/commits/5d4a17e2f05c95e18b68c73404b36263338ce912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index d4257108c7b8..5ca48e0174de 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yfinance";
-  version = "1.5.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranaroussi";
     repo = "yfinance";
     tag = finalAttrs.version;
-    hash = "sha256-5ynbdBys7uTcvsKQB44aoe8PmQgqP28wPtOATcv8I7g=";
+    hash = "sha256-nM6vpxMZmPAw+aNg3U3/zvQ6I8Tzv0gM2IkadexJMC0=";
   };
 
   build-system = [ setuptools ];
