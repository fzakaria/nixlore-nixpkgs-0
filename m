From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.yfinance: 1.5.1 -> 1.8.0
Date: Wed, 11 Nov 2026 00:39:11 +0000
Message-ID: <586500.patch.4966a55c6812@nixpkgs.nixlore.dev>
In-Reply-To: <586500@nixpkgs.nixlore.dev>
References: <586500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586500/commits/4966a55c681289b2ec4bd4078f073f1134dcdc14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ranaroussi/yfinance/compare/1.5.1...1.8.0

Changelog: https://github.com/ranaroussi/yfinance/blob/1.8.0/CHANGELOG.rst
---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index d4257108c7b8..9605230c0e83 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yfinance";
-  version = "1.5.1";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranaroussi";
     repo = "yfinance";
     tag = finalAttrs.version;
-    hash = "sha256-5ynbdBys7uTcvsKQB44aoe8PmQgqP28wPtOATcv8I7g=";
+    hash = "sha256-gLZqLRecRsteZI8F8yRTNzNXGzumtRegQtWv/r90hIE=";
   };
 
   build-system = [ setuptools ];
